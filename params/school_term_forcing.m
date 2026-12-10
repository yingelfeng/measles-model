function b = school_term_forcing(t,p)
% school term forcing based on the following equations:
% B(t) =
% β (1 + 2(1 − p)a), during the school term,
% β (1 − 2pa), during vacation
% where p is the fraction of the year spent in school term (computed below
% from the holiday ranges), so that the yearly average of B(t) equals β.
%
% vacations are april 10-15, july 18 - sept 9, oct 27 - nov 4, and dec 31 -
% jan 7 (first day of holiday to first day back, with day 1 = jan 1).
% based on school terms in the UK (Allotey 2017, Table 2.1).

    % holiday intervals [start, end) in day of year (day 1 = Jan 1, day 0 = Dec 31, 365-day year)
    holidays = [  0   7;
                100 105;
                199 252;
                300 308];
    year_len = 365;

    % fraction of the year in school term (292/365 for the ranges above)
    p_school = 1 - sum(holidays(:,2) - holidays(:,1)) / year_len;

    day = mod(t, year_len);
    in_holiday = any(day >= holidays(:,1) & day < holidays(:,2));

    if ~in_holiday
        b = p.beta * (1 + 2*(1 - p_school)*p.a);
    else
        b = p.beta * (1 - 2*p_school*p.a);
    end
end

