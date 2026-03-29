% Student Name: Fiona Wangsawidjaja
% ID: 1292524
% MINI PROJECT ENGR20 
% This program helps different sized businesses analyze their growth using
% information about their profit and expenses. 

msgbox("Hi! This program helps you analyze and vizualize how your business is doing.");
businessName = inputdlg("Please enter the name of your business: ", 'Business Name');
businessName = businessName{1, 1};

question = {"What type of business are you?"};
mChoices = {'Small start-up', 'Medium sized business', 'Large enterprise'};
choice = menu(question, mChoices);

salesData = {'Sales data (month 1)', 'Sales data (month 2)', 'Sales data (month 3)', 'Sales data (month 4)', 'Sales data (month 5)', 'Sales data (month 6)', 'Sales data (month 7)', 'Sales data (month 8)', 'Sales data (month 9)', 'Sales data (month 10)', 'Sales data (month 11)', 'Sales data (month 12)'};
dataSalesCell = inputdlg(salesData, "Sales data");
salesList = conversionCell2Array(dataSalesCell);

expensesData = {'Expenses data (month 1)', 'Expenses data (month 2)', 'Expenses data (month 3)', 'Expenses data (month 4)', 'Expenses data (month 5)', 'Expenses data (month 6)', 'Expenses data (month 7)', 'Expenses data (month 8)', 'Expenses data (month 9)', 'Expenses data (month 10)', 'Expenses data (month 11)', 'Expenses data (month 12)'};
dataExpensesCell = inputdlg(expensesData, "Expenses data");
expensesList = conversionCell2Array(dataExpensesCell);

profitList = salesList - expensesList;

months = [1:12];

figure(1);
subplot(2, 2, 1);
hold on
salesPlot = plot(months, salesList);
salesPlot.Color = 'b';
salesPlot.Marker = 'x';

legend('Sales');
ylabel("Sales in USD ($)");
xlabel('Time (months)');
title("Sales Graph");
hold off

subplot(2, 2, 2);
hold on 
expensesPlot = plot(months, expensesList);
expensesPlot.Color = 'r';
expensesPlot.Marker = 'o';

legend('Expenses');
ylabel("Expenses in USD ($)");
xlabel('Time (months)');
title("Expenses Graph");
hold off

subplot(2, 2, 3);
hold on 
profitPlot = plot(months, profitList);
profitPlot.Color = [0 0.5 0];
profitPlot.Marker = '+';

legend('Profit');
ylabel("Profit in USD ($)");
xlabel('Time (months)');
title("Profit Graph");
hold off

subplot(2, 2, 4);
hold on 
salesPlot = plot(months, salesList, 'Marker', 'x', 'Color', 'b', 'LineWidth', 1);

expensesPlot = plot(months, expensesList, 'Marker', 'o', 'Color', 'r', 'LineWidth', 1);

profitPlot = plot(months, profitList, 'Marker', '+', 'Color', [0 0.5 0], 'LineWidth', 1);

legend('Sales', 'Expenses', 'Profit');
ylabel('USD ($)');
xlabel('Time (months)');
title("Comparison Graph for Sales, Expenses, and Profits");
hold off

tax = inputdlg("Please enter how much your business gets taxed (in %): ");
taxNum = str2num(tax{1, 1});
profitAftTax = sum(profitList) - (sum(profitList)) * (taxNum/100);
avg_sales = sum(salesList)/12;
avg_profit = sum(profitList)/12;

profitability1 = (sum(profitList(1:3)) / sum(salesList(1:3))) * 100;
profitability2 = (sum(profitList(4:6)) / sum(salesList(4:6))) * 100;
profitability3 = (sum(profitList(7:9)) / sum(salesList(7:9))) * 100;
profitability4 = (sum(profitList(10:12)) / sum(salesList(10:12))) * 100;

if choice == 1
    fprintf("General report: \n");
    fprintf("Total profit after tax: %.2f\n", profitAftTax);
    fprintf("Average sales per month: %.2f\n", avg_sales);
    fprintf("average profit per month: %.2f\n", avg_profit);
    
    fprintf("\n")
    if avg_sales < 10000
        fprintf("Your average monthy sales is below the average monthly sales for a small business.\n");
        fprintf("Tips to increase sales: You could consider improving marketing using social media platforms like Tiktok, Instagram, etc. Understand your customers more by sending out surverys and consider some promotions/deals to increase customer loyalty.\n");
    else
        fprintf("Your average monthy sales is over the average monthly sales for a small business!\n");
    end
    
    fprintf("\n");
    if avg_profit < 2000
        fprintf("Your average monthy sales is below the average monthly profit for a small business.\n");
        fprintf("Tips to increase profit: Consider reducing operational costs by eliminating any inefficiencies in the production process. Try to increase target market or consider selling portions of ownership to invest more in technology/automation/training.\n");
    else
        fprintf("Your average monthy profit is over the average monthly sales for a small business!\n");
    end
    
    fprintf("\n");
    fprintf("Quarterly Profitability For %s This Year:\n", businessName);
    fprintf("Quarter 1: %.2f%%\n", profitability1);
    fprintf("Quarter 2: %.2f%%\n", profitability2);
    fprintf("Quarter 3: %.2f%%\n", profitability3);
    fprintf("Quarter 4: %.2f%%\n", profitability4);
    
    fprintf("\n");
    fprintf("%s's Growth: ");
    if profitList(12) > profitList(1)
        fprintf("Your business shows to be earning %.2f more profit than it started with! There is an overall growth in profit over the year.\n", profitList(12) - profitList(1));
    else
        fprintf("Your business earned %.2f profit less than when it started. There is a decline in growth for profit compared to the start of the year.\n", profitList(12) - profitList(1));
    end
   
elseif choice == 2
    fprintf("General report: \n");
    fprintf("Total profit after tax: %.2f\n", profitAftTax);
    fprintf("Average sales per month: %.2f\n", avg_sales);
    fprintf("average profit per month: %.2f\n", avg_profit);
    
    fprintf("\n")
    if avg_sales < 100000
        fprintf("Your average monthy sales is below the average monthly sales for a medium business.\n");
        fprintf("Tips to increase sales: Consider trying to expand into new markets or regions to expand target market. Also consider investing more in digital marketing strategies.\n");
    else
        fprintf("Your average monthy sales is over the average monthly sales for a medium business!\n");
    end
    
    fprintf("\n");
    if avg_profit < 20000
        fprintf("Your average monthy sales is below the average monthly profit for a medium business.\n");
        fprintf("Tips to increase profit: Consider overlooking operations again to find areas to improve operational efficiency and consider investing in technology to automate repetitive tasks.\n");
    else
        fprintf("Your average monthy profit is over the average monthly sales for a medium business!\n");
    end

    fprintf("\n");
    fprintf("Quarterly Profitability For %s This Year:\n", businessName);
    fprintf("Quarter 1: %.2f%%\n", profitability1);
    fprintf("Quarter 2: %.2f%%\n", profitability2);
    fprintf("Quarter 3: %.2f%%\n", profitability3);
    fprintf("Quarter 4: %.2f%%\n", profitability4);
    
    fprintf("\n");
    fprintf("%s's Growth: \n");
    if profitList(12) > profitList(1)
        fprintf("Your business shows to be earning %.2f more profit than it started with! There is an overall growth in profit over the year.\n", profitList(12) - profitList(1));
    else
        fprintf("Your business earned %.2f profit less than when it started. There is a decline in growth for profit compared to the start of the year.\n", profitList(12) - profitList(1));
    end

elseif choice == 3
    fprintf("General report: \n");
    fprintf("Total profit after tax: %.2f\n", profitAftTax);
    fprintf("Average sales per month: %.2f\n", avg_sales);
    fprintf("average profit per month: %.2f\n", avg_profit);
    
    fprintf("\n")
    if avg_sales < 1000000
        fprintf("Your average monthy sales is below the average monthly sales for a large business.\n");
        fprintf("Tips to increase sales: Consider diversifying product lines and target market. Try to explore global markets or find strategic partnerships to expand business influence even further.\n");
        fprintf("Your average monthy sales is over the average monthly sales for a large business!\n");
    end
    
    fprintf("\n");
    if avg_profit < 100000
        fprintf("Your average monthy sales is below the average monthly profit for a large business.\n");
        fprintf("Tips to increase profit: Try to optimize the supply chain and analyze data at scale to reduce waste and improve resource allocation and supply management efficiency.\n");
    else
        fprintf("Your average monthy profit is over the average monthly sales for a large business!\n");
    end
    
    fprintf("\n");
    fprintf("Quarterly Profitability For %s This Year:\n", businessName);
    fprintf("Quarter 1: %.2f%%\n", profitability1);
    fprintf("Quarter 2: %.2f%%\n", profitability2);
    fprintf("Quarter 3: %.2f%%\n", profitability3);
    fprintf("Quarter 4: %.2f%%\n", profitability4);
    
    fprintf("\n");
    fprintf("%s's Growth: \n");
    if profitList(12) > profitList(1)
        fprintf("Your business shows to be earning %.2f more profit than it started with! There is an overall growth in profit over the year.\n", profitList(12) - profitList(1));
    else
        fprintf("Your business earned %.2f profit less than when it started. There is a decline in growth for profit compared to the start of the year.\n", profitList(12) - profitList(1));
    end

end
