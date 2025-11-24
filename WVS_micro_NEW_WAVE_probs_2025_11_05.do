* ---- WVS_2024_01_03.do
import excel "E:\projekte\worldvalue\country_listen.xlsx", sheet("Tabelle1") clear

replace A = rtrim(ltrim(A))
compress A 
sort A
bysort A: gen e=1 if _n == 1
keep if e==1
save country_list.dta, replace


*--- check S017 (reponse adjustment weight) and S018 (country weight N= 1000)
* --- https://www.worldvaluessurvey.org/WVSContents.jsp?CMSID=WEIGHT&CMSID=WEIGHT
*cd E:\projekte\worldvalue\ 
cd E:\projekte\WVS\ 

* ---- culumative file 1981-2020
*use WVS_TimeSeries_stata_v1_6.dta, clear
use WVS_trends_3_0.dta, clear
tab1 S002 S003
tab X025  

descr S018 S017 pwght

 tab1 X025 X025R X025A_01  X023R
*log using describe2021.txt , replace text
*descr _all
*log close
        
descr X046 X048ISO X048WVS X048H_N1	

*---- add vars, test if already existent
renvars studyno  	version  	doi      	stdyno_w 	versn_w  	S001     	S002     	S002VS   	S003     	COW_NUM  	COW_ALPHA	S004     	S006     	S007     	S007_01  	S008     	S009     	mode     	S010     	S011A    	S011B    	S012     	S013     	S013B    	S016     	S016a    	S017     	S018     	S019     	pwght    	S020     	S021     	S022     	S023     	S024     	S025     	A001     	A002     	A003     	A004     	A005     	A006     	A007     	A008     	A009     	A010     	A011     	A012     	A013     	A014     	A015     	A016     	A017     	A018     	A019     	A025     	A026     	A027     	A029     	A030     	A032     	A034     	A035     	A038     	A039     	A040     	A041     	A042     	A046     	A047     	A048     	A049     	A058     	A059     	A060     	A061     	A062     	A063     	A064     	A065     	A066     	A067     	A068     	A069     	A070     	A071     	A071B    	A071C    	A072     	A073     	A074     	A075     	A076     	A077     	A078     	A079     	A080     	A080_01  	A080_02  	A081     	A082     	A083     	A084     	A085     	A086     	A087     	A088     	A088B    	A088C    	A089     	A090     	A091     	A092     	A093     	A094     	A096     	A097     	A098     	A099     	A100     	A101     	A102     	A103     	A104     	A105     	A106     	A106B    	A106C    	A107     	A108     	A109     	A110     	A111     	A112     	A113     	A114     	A115     	A116     	A117     	A118     	A119     	A120     	A124_01  	A124_02  	A124_03  	A124_04  	A124_05  	A124_06  	A124_07  	A124_08  	A124_09  	A124_10  	A124_11  	A124_12  	A124_14  	A124_16  	A124_17  	A124_18  	A124_19  	A124_24  	A124_27  	A124_28  	A124_29  	A124_30  	A124_34  	A124_35  	A124_36  	A124_37  	A124_38  	A124_42  	A124_43  	A124_45  	A124_46  	A124_47  	A124_48  	A124_49  	A124_50  	A124_51  	A124_52  	A165     	A168     	A168A    	A169     	A170     	A173     	A189     	A190     	A191     	A192     	A193     	A194     	A195     	A196     	A197     	A198     	B001     	B002     	B003     	B005     	B006     	B007     	B008     	B009     	C001     	C001_01  	C002     	C002_01  	C004     	C005     	C006     	C008     	C009     	C010     	C011     	C012     	C013     	C014     	C015     	C016     	C017     	C018     	C019     	C020     	C021     	C022     	C023     	C024     	C025     	C027_90  	C031     	C033     	C034     	C036     	C037     	C038     	C039     	C040     	C041     	C042B1   	C042B2   	C042B3   	C042B4   	C042B5   	C042B6   	C042B7   	C059     	C060     	C061     	D001     	D001_B   	D002     	D003     	D004     	D005     	D006     	D007     	D008     	D009     	D010     	D011     	D012     	D013     	D014     	D015     	D016     	D017     	D018     	D019     	D022     	D023     	D024     	D026_03  	D026_05  	D027     	D028     	D029     	D030     	D031     	D032     	D033     	D034     	D035     	D036     	D037     	D038     	D043     	D054     	D055     	D056     	D057     	D058     	D059     	D060     	D061     	D062     	D063     	D066_B   	D078     	D081     	E001     	E002     	E003     	E004     	E005     	E006     	E012     	E014     	E015     	E016     	E017     	E018     	E019     	E020     	E022     	E023     	E025     	E025B    	E026     	E026B    	E027     	E028     	E029     	E032     	E033     	E034     	E035     	E036     	E037     	E038     	E039     	E040     	E041     	E045     	E046     	E047     	E048     	E049     	E050     	E051     	E052     	E053     	E054     	E055     	E056     	E057     	E058     	E059     	E060     	E061     	E069_01  	E069_02  	E069_03  	E069_04  	E069_05  	E069_06  	E069_07  	E069_08  	E069_09  	E069_10  	E069_11  	E069_12  	E069_13  	E069_14  	E069_15  	E069_17  	E069_18  	E069_18A 	E069_19  	E069_20  	E069_21  	E069_22  	E069_23  	E069_24  	E069_25  	E069_26  	E069_27  	E069_29  	E069_30  	E069_31  	E069_33  	E069_40  	E069_41  	E069_42  	E069_43  	E069_44  	E069_45  	E069_54  	E069_55  	E069_56  	E069_59  	E104     	E105     	E106     	E107     	E108     	E109     	E110     	E111     	E111_01  	E112     	E113     	E114     	E115     	E116     	E117     	E118     	E119     	E120     	E121     	E122     	E123     	E124     	E125     	E128     	E129     	E135     	E136     	E137     	E138     	E139     	E140     	E141     	E142     	E143     	E150     	E179WVS  	E180WVS  	E182     	E188     	E189     	E190     	E191     	E217     	E218     	E220     	E221B    	E222     	E222B    	E224     	E225     	E226     	E227     	E228     	E229     	E233     	E233A    	E233B    	E234     	E235     	E236     	E238     	E248     	E248B    	E250     	E254     	E254B    	E255     	E258B    	E259B    	E260B    	E261B    	E262B    	E263     	E264     	E265_01  	E265_02  	E265_03  	E265_04  	E265_05  	E265_06  	E265_07  	E265_08  	E265_09  	E266     	E290     	F001     	F003     	F004     	F005     	F006     	F007     	F008     	F009     	F010     	F022     	F024     	F025     	F025_WVS 	F027     	F028     	F028B    	F029     	F031     	F032     	F033     	F034     	F035     	F036     	F037     	F038     	F040     	F041     	F042     	F043     	F044     	F045     	F046     	F047     	F048     	F049     	F050     	F051     	F052     	F053     	F054     	F055     	F057     	F059     	F060     	F062     	F063     	F064     	F065     	F066     	F067     	F102     	F103     	F104     	F105     	F114A    	F114B    	F114C    	F114D    	F115     	F116     	F117     	F118     	F119     	F120     	F121     	F122     	F123     	F125     	F126     	F127     	F128     	F129     	F130     	F132     	F135     	F135A    	F136     	F139     	F140     	F141     	F142     	F143     	F144     	F144_02  	F199     	F200     	F201     	F202     	F203     	G001     	G001CS   	G002     	G002CS   	G003CS   	G005     	G006     	G007_01  	G007_18_B	G007_33_B	G007_34_B	G007_35_B	G007_36_B	G016     	G017     	G018     	G019     	G020     	G021     	G022A    	G022B    	G022C    	G022D    	G022E    	G022F    	G022K    	G022L    	G022M    	G022N    	G023     	G026     	G027     	G027A    	G027B    	G052     	G062     	G063     	G255     	G256     	G257     	H001     	H002_01  	H002_02  	H002_03  	H002_04  	H002_05  	H003_01  	H003_02  	H003_03  	H004     	H005     	H006_01  	H006_02  	H006_03  	H006_04  	H006_05  	H008_01  	H008_02  	H008_03  	H008_04  	H009     	H010     	H011     	I001     	I002     	V001     	V001A    	V001A_01 	V002     	V002A    	V002A_01 	V004AF_01	V004AM_01	V004RF   	V004RM   	V097EF   	W002A_01 	W002D    	W002R    	W003     	X001     	X002     	X002_02A 	X002_02B 	X003     	X003R    	X003R2   	X007     	X008     	X011     	X011A    	X012     	X013     	X023     	X023R    	X025     	X025A_01 	X025CSWVS	X025R    	X026     	x026_01  	X028     	X031     	X036     	X040     	X041     	X043     	X044     	X045     	X046     	X047_WVS 	X047CS   	X047R_WVS	X048H_N1 	X048I_N2 	X048ISO  	X048WVS  	X049     	X049A    	X049CS   	X050     	X050C    	X051     	X052     	X053     	X054     	X055     	Y001     	Y002     	Y003     	Y010     	Y011     	Y011A    	Y011B    	Y011C    	Y012     	Y012A    	Y012B    	Y012C    	Y013     	Y013A    	Y013B    	Y013C    	Y014     	Y014A    	Y014B    	Y014C    	Y020     	Y021     	Y021A    	Y021B    	Y021C    	Y022     	Y022A    	Y022B    	Y022C    	Y023     	Y023A    	Y023B    	Y023C    	Y024     	Y024A    	Y024B    	Y024C / ///
study_number	Version  	Doi      	Study_number_wave    	Version_wave                                             	Study                                                      	WVS_wave            	chronology   	CountryNumeric                          	CountryCoWNumeric	CoWcountrycode_alpha    	Set	originalID	unifiedID	unifiedID_EVS_WVS	interviewer	Country_Alpha_2                          	Mode     	length_interview	time_s	time_e	Date_interview 	interested	privacy	lang_interview	lang_interview_a2	Weight                                                     	equi_weight_1000	equi_weight_1500	Pwght    	year_survey	cwssy	ym_field_start	ym_field_end	Country_wave                                             	Country_year                                             	ImpFamily	ImpFriends	ImpLeisure	ImpPolitics	ImpWork	ImpReligion	Service_others_important     	happiness	health	excited	restless	proud	lonely	pleased	bored	on_top_world	depressed	things_go_way	upset_critique	love_parents	Parents_resp_child	child_manners	child_independence	child_hard_work	child_responsibility	child_imagination	child_tolerance_resp	child_saving	child_perseverance	child_relig_faith	child_unselfishness	child_obedience	abort_health	abort_handicapped	abort_not_maried	abort_not_more_child	spend_time_friends	spend_time_colleagues	spend_time_religion	spend_time_orgainzat	discuss_pol_matters	persuading_others	memb_welfare	memb_religious	memb_educ_culture	memb_labor_uni	memb_parties	memb_local_pol	memb_human_right	memb_ecology_a	memb_ecolog	memb_animal_right	memb_professional	memb_youth_work	memb_sports	memb_womens	memb_peace	memb_health	memb_consumer	memb_other	memb_none	memb_humanitarian	memb_self_help	voluntary_welfare	voluntary_religious	voluntary_educ_culture	voluntary_labor_uni	voluntary_parties	voluntary_local_pol	voluntary_human_right	voluntary_ecology_a	voluntary_ecolog	voluntary_animal_right	voluntary_professional	voluntary_youth_work	voluntary_sports	voluntary_womens	voluntary_peace	voluntary_health	voluntary_other	voluntary_none	inactive_religious	inactive_sports	inactive_educ_culture	inactive_labor_uni	inactive_parties	inactive_ecology	inactive_professional	inactive_humanitarian	inactive_other	inactive_consumer	inactive_self_help	vol_soli	vol_comp	vol_opp	vol_duty_moral	vol_suffer_ident	vol_time	vol_satis	vol_relig_belief	vol_help	vol_local_comm	vol_soc_pol_change	vol_social	vol_new_skills	vol_not_refuse	neighb_crime	neighb_diff_race	neighb_drinkers	neighb_emotio_unst	neighb_muslims	neighb_immigrants	neighb_AIDS	neighb_drugs	neighb_homosexuals	neighb_jews	neighb_evangelists	neighb_diff_reli	neighb_milit_min	neighb_not_country	neiggb_gypsies	neighb_extremists	neighb_trafficants	neighb_christians	neighb_right_wing_extr	neighb_large_families	neighb_hindus	neighb_north_america	neighb_black	neighb_white	neighb_coloured	neighb_Indians	neighb_kurds	neighb_unmarried_coup	neighb_diff_lang	neighb_sunnis	neighb_shia	neighb_french	neighb_british	neighb_iranian	neighb_kuwaiti	neighb_turkish	neighb_jordanian	Most_people_can_trusted	people_try_take_advantage	people_try_take_advantage_10p	Good_human_relationships	SatisfactionLife	freedom_choice_control	Schwartz_new_ideas	Schwartz_rich	Schwartz_secure	Schwartz_good_time	Schwartz_help	Schwartz_successful	Schwartz_adventure_risks	Schwartz_behave_properly	Schwartz_environment	Schwartz_tradition	inc_environ	taxes_pollution	reduce_pollution	talk_environ_anxious	unemp_environ	environment_less_urgent	envir_growth	Human_nature	Men_job_women	Men_job_women_01	priority_natives	priority_natives_01	older_retire	work_handic	Satis_financ_househ	Work_leisure	First_choice_job	secnd_choice_job	job_pay	job_not_pressure	job_security	job_respected	job_hours	job_initiative	job_holidays	job_achieve	job_responsible	job_interesting	job_abilities	job_people	job_promotion	job_useful	job_meet_people2	job_none	pride_in_work	Job_satisfaction	Freedom_decision_job	develop_talents	Humiliating_money_no_work	no_work_lazy	Work_duty	not_work	less_spare_time	work_business	do_best_regardl_pay	have_to	notw_interf_life	important_in_life	never_paid_job	work_not_know	secretary_paid_more	How_managed	Following_instruct	trust_family	trust_family_b	Satisf_home_life	sh_part_religion	sh_part_moral	sh_part_soc_att	sh_part_politic_view	sh_part_sex_att	sh_parents_no_attitudes	sh_parents_miss	sh_part_religion_b	sh_part_moral_b	sh_part_soc_att_b	sh_part_politic_view_b	sh_part_sex_att_b	sh_parents_no_attitudes_b	sh_parents_miss_b	Ideal_N_child	Child_home_fm	woman_children_fulfilled	Marriage_out_dated	Woman_single	sex_freedom	Duty_children	duty_parent	marrFaith	marrIncome	marrSameSocBackg	marrRespect	marrReligious_beliefs	marrHousing	marrPolitics	marrTolerance	marrApartInLaws	marrSex	marrHHCores	marrChildren	marrInterestTaste	goal_parents_proud	friends_respect	rel_work_mother	housewife_fulfilling	hw_contr_inc	Men_better_lead	University_boy_girl	child_suff_work_moth	Women_home_children	Job_women_indep_b	women_inc_husb	Men_better_busin	Homosex_parents	aims_cnt_1st	aims_cnt_2nd	aims_resp_1st	aims_resp_2nd	most_1st	most_2nd	willing_fight	fut_changes_less_material	fut_changes_less_imp_work	fut_changes_more_technology	fut_changes_individual	fut_changes_resp_authority	fut_changes_family	fut_changes_natural_life	scientific_advances	interest_politics	pa_sign	pa_sign_done	pa_boycotts	pa_boycotts_done	pa_demo	pa_illegal_strike	pa_occupy_build	freedom_equality	political_scale	attitues_society	income_inequality	priv_state_own_business	gov_repons	job_tak_unemp	competition_good_bad	hard_work_success	Wealth_accumulation                                        	major_changes_life	new_old_ideas	pers_changes	pers_successful	pers_conv_others	pers_model_others	pers_getting	pers_own_others_envy	pers_responsibility	pers_sure	pers_advice	pers_none	economy_changes	more_open_public	freedom_individuals	noth_unjust_law	reform_too_rapid	conf_churches	conf_armed_forced	conf_education	conf_press	conf_labour_unions	conf_police	conf_parliament	conf_civil_serv	conf_social_sec	conf_television	conf_government	conf_parties	conf_companies	conf_ecol_movement	conf_womens_movement	conf_justice_courts	conf_EU	conf_regional_org	conf_NATO	conf_UN	conf_Arab_league	conf_ASEAN	conf_OAU	conf_NAFTA	conf_AndeanPact	conf_Mercorsur	conf_SAARC	conf_APEC	conf_FCT	conf_UASO	conf_local_gov	conf_humanitarian	conf_Banks	conf_CARICOM	conf_CIS	conf_CER	conf_IMF	conf_Universities	conf_O_islamic_World	conf_OAE	conf_CCASG	appr_ecology_mov	appr_anti_nuclear	appr_disrarm_mov	appr_human_rights	appr_womens_mov	appr_antiApartheid	satis_democracy_develops	rate_pol_system	satis_pol_system	rate_pol_system_before	rate_pol_system_10y	pol_syst_strong_leader	pol_syst_experts_dec	pol_syst_army_rule	pol_syst_democracy	pol_syst_firm_cooperating	gov_order_freedom	demo_economy_badly	democra_squabbling	democra_no_order	democra_better	repspect_HR	satis_national_office	big_interest_peop_benefit	econ_aid_to_poor_count	who_preace	who_environment	who_aid_to_develop	who_refugess	who_human_rights	C_not_solve_environment	C_not_solve_crime	C_not_solve_unemployment	Immigrant_policy	How_often_follows_politics                     	which_party_1st	which_party_2nd	which_party_never	freq_TV	TV_most_important_entertain	why_people_need_1st	why_people_need_2nd	science_tech_lives_better	science_tech_opportun	science_tech_not_enough_faith	pol_act_peaceful	pol_act_other	pol_act_rec_other	dem_tax_rich	dem_religious_laws	dem_free_elec	dem_state_aid_unemp	dem_army_gov_incompetent	dem_civil_rights_protected	dem_women_same_rights	dem_incom_equal	dem_obey_rulers	science_better_worse	Importance_of_democracy           	Democraticness_own_C	most_serious_prob_1st	info_newspaper	info_newspaper_b	info_printed	info_talk_friends_coll	info_talk_friends_coll_b	how_often_uses_PC                     	inf_source_TV	inf_source_Radio	inf_source_Mobile	inf_source_email	inf_source_Inet	vote_local	vote_national	election_fairly	election_rare_opposition	election_TV_gov	election_bribed	election_journa_fair	election_officials	election_rich_buy	election_threatend	election_offered	honest_elections	just_pol_violence	think_purp_live	think_death	meaningful_God	best_out_life	death_inevitable	Death_meaning_God	Death_resting	Sorrow_meaning_God	life_no_meaning	good_evil	religious_denom	Rel_denom_maj	Rel_denom_det	Rel_denom_form	relig_serv	often_pray	Raised_religiously	relig_serv_birth	relig_serv_marr	relig_serv_death	Religious_person	churches_moral	churches_family	churches_spiritual	churches_social	churches_disarmament	churches_abortion	churches_world_prob	churches_adultery	churches_unemployment	churches_racial_discrim	churches_euthanasia	churches_homosex	churches_ecology	churches_gov_policy	BelieveGod	Believe_life_death	Believe_soul	Believe_hell	Believe_heaven	Believe_Sin	Believe_re_incarnation	Believe_devil	Believe_resurrection_dead	PersonalGodSpirit	importantGod	comf_strength_religion	prayer_meditation	Pray_outside_services_1	Pray_outside_services_2	Pol_no_God_unfit	Relig_lead_not_influence	more_relig_public	Relig_leaders_not_gov	just_gov_ben	just_stealing	just_beating_child	just_violence	just_avoid_fare	just_cheating_taxes	just_accept_bribe	just_homosexuality	just_prostitution	just_abortion	just_divorce	just_euthanasia	just_suicide	just_joyriding	just_soft_drugs	just_lying	just_adultery	just_litter	just_driving_alcohol	just_casual_sex	just_sex_under_age	just_sex_before_marriage	just_poli_assassination	just_buy_stolen	just_keep_money	just_fight_police	just_no_report_damage	just_threat_workers_no_strike	just_kill_self_defence	just_death_penalty	just_man_beat_wife	religion_norms_cerem	religion_after_death	religion_always	religion_only_my	geo_belong_1st	geo_belong_1stC	geo_belong_to_2nd	geo_belong_to_2ndC	geo_belong_last	Citizen_of	national_proud	trust_other_inC	Trust_neighborhood_b	Trust_personally_b	Trust_first_time_b	Trust_another_relig_b	Trust_another_nation_b	Lang_home	birth_country	When_to_country	world_citizen	local_comm	citizen_of_cnty	cit_lA	cit_NA	cit_EU	cit_APEC	cit_ASIA	cit_Mercorsur	cit_AU	cit_Arab_maghreb_U	cit_ASEAN	cit_Arab_U	auton_individual	Mother_immigrant	Father_immigrant	Respondent_immigrant	Respondent_citizen	impact_immig	close_feel_continent	close_feel_world	close_feel_village_town	close_feel_region	close_feel_country	Secure_neighb	Freq_neighbRobberies	Freq_neighbAlcohol	Freq_neighbPolice	Freq_neighbRacist	Freq_neighbDrug_sale	sec_not_much_money	sec_not_out_night	sec_knife_gun	victim	family_victim	Worries_lose_job	Worries_no_educ_child	Worries_war	Worries_terrorist_attack	Worries_civil_war	gone_without_enough	unsafe_crime_home	gone_without_needed	gone_without_cash	gov_video	gov_emails	gov_collect_info	bad_effect_science	not_imp_know_science	Father_born_in_country	Father_country_birth	Father_country_birth_b	Mother_born_in_country	Mother_country_birth	Mother_country_birth_b	educ_father	educ_mother	educ_father_rec	educ_mother_rec	father_occup	educ_spouse	educ_spouse_C	educ_spouse_rec	empstat_spouse	Sex	Year_birth	country_birth_x	country_birth	Age	Age_rec6intervals	Age_rec3	Marital_status	married_before	n_children	had_any_children	n_children_still_home	Npeople_household	educ_age	educ_age_rec	educ_level	educ_level_ISCED	Education_country	educ_level_rec	live_parents	live_parents_4	Employment_status	supervising	Occupational_group	chief_earner	chief_earner_emp	chief_earner_job	savings	Social_class_subj	Social_class_subj6	Scale_incomes	income_c	Subjective_income3	Region_NUTS_1	Region_NUTS_2	Region_ISO_3166_2	Region_interview	Settlement_size	Settlement_size_5	size_town_C	habitat	Urban_Rural	Ethnic_group	Institution_occupation	task_manaul_cognitive	task_routine_creative	tast_independence	Post_Materialist12	Post_Materialist4	AutonomyIndex	WSecular	WDefiance	WDefiance_Inv_auth	WDefiance_Inv_pride	WDefiance_Inverse_devout	WDisbelief	WDisbelief_Inverse_religion	WDisbelief_Inv_rel_pers	WDisbelief_Inv_rel_prac	WRelativism	WRelativism_Inv_conform1	WRelativism_Inv_conform2	WRelativism_Inv_conform3	WScepticism	WScepticism1_Inv_army	WScepticism2_Inv_police	WScepticism3_Inv_courts	WEmancipative	WezelAutonomy	WAutonomy1_Indep_kid	WAutonomy2_Imagin_kid	WAutonomy3_Obed_kid	WEquality	WEquality1_Gender_job	WEquality2_Gender_politics	WEquality3_Gender_education	WChoice	WChoice1_Homosex_accept	WChoice2_Abort_accept	WChoice3_Divorce_accep	WVoice	WVoice1	WVoice2	WVoice3

    

		
   // add vars here

   
 tab  year_survey	 

global out "E:\projekte\a5\WVS\out"
global graph "E:\projekte\a5\WVS\graphs"
global data "E:\projekte\a5\WVS\data"   

numlabel _all , add
	
save $data/WVS_trends_3_0_1981_2022.dta, replace


*-----------------------------------------
*-----------------------------------------
*---- start here -------------------------
*-----------------------------------------
*-----------------------------------------
global out "E:\projekte\a5\WVS\out"
global graph "E:\projekte\a5\WVS\graphs"
global data "E:\projekte\a5\WVS\data"   


use $data/WVS_trends_3_0_1981_2022.dta, clear
gen country = CountryCoWNumeric
tab country, nolabel
tab country

gen Wave = WVS_wave

tab1 Country_wave country Wave
tab Country_wave
tab Country_year
descr Country_year
gen Country_y = Country_year
lab val Country_y S025
tab Country_y

gen Wo_indep = Job_women_indep_b

gen only_accept_relig  = religion_only_my

* ---- other dependent variables
tab1 housewife_fulfilling hw_contr_inc Men_job_women University_boy_girl child_suff_work_moth 
tab only_accept_relig 
tab1 live_parents 
*All_religions_taught Wo_educated Wo_work Wo_indep 

* --- still lives in parental household
tab live_parents

descr rel_work_mother housewife_fulfilling hw_contr_inc Men_better_lead University_boy_girl child_suff_work_moth Women_home_children Job_women_indep_b women_inc_husb Men_better_busin

* ---------- educational levels
descr educ_age educ_age_rec educ_level educ_level_ISCED Education_country educ_level_rec
tab1 educ_level educ_level_ISCED educ_level_rec

tab University_boy_girl 

* ------------ hier weiter
tab year
tab CoWcountrycode_alpha
gen IDcountry = CoWcountrycode_alpha

tab Ethnic_group, mis 

tab country
tab country , nolabel

tab conf_justice_courts
tab1 conf_justice_courts conf_churches conf_companies conf_government conf_civil_serv conf_parliament   conf_labour_unions   conf_press conf_education  

foreach var of varlist conf_justice_courts conf_churches conf_EU conf_NATO conf_UN conf_Arab_league conf_ASEAN conf_OAU conf_NAFTA conf_AndeanPact conf_Mercorsur conf_SAARC conf_APEC conf_FCT conf_UASO conf_CARICOM conf_O_islamic_World conf_OAE conf_CCASG{
	replace `var' = . if `var' < -1
	replace `var' = 3 if `var' == -1 // don't know is not very much
} 

sum conf_justice_courts conf_churches conf_EU conf_NATO conf_UN conf_Arab_league conf_ASEAN conf_OAU conf_NAFTA conf_AndeanPact conf_Mercorsur conf_SAARC conf_APEC conf_FCT conf_UASO conf_CARICOM conf_O_islamic_World conf_OAE conf_CCASG

sum IDcountry country year Sex Year_birth Age educ_level_rec educ_level Employment_status chief_earner Urban_Rural Marital_status  ///
ImpFamily ImpFriends ImpLeisure ImpPolitics ImpWork ImpReligion Most_people_can_trusted ///
people_try_take_advantage SatisfactionLife freedom_choice_control Men_job_women priority_natives ///
Satis_financ_househ trust_family_b Child_home_fm woman_children_fulfilled Marriage_out_dated Woman_single  women_inc_husb ///
housewife_fulfilling Men_better_lead University_boy_girl   ///
Rel_denom_maj Rel_denom_det relig_serv Religious_person BelieveGod Believe_life_death Believe_soul /// 
Believe_hell Believe_heaven Believe_Sin importantGod  national_proud ///
Trust_neighborhood_b Trust_personally_b Trust_first_time_b Trust_another_relig_b Trust_another_nation_b ///
Lang_home Mother_immigrant Father_immigrant Respondent_immigrant Respondent_citizen ///
 Freq_neighbRobberies Freq_neighbAlcohol Freq_neighbPolice Freq_neighbRacist Freq_neighbDrug_sale ///
sec_not_much_money sec_not_out_night sec_knife_gun victim family_victim  Worries_civil_war unsafe_crime_home ///
 live_parents Employment_status  chief_earner savings ///
 Men_better_busin Immigrant_policy just_homosexuality Secure_neighb ///
Social_class_subj Scale_incomes Subjective_income3 Settlement_size Settlement_size_5 Post_Materialist12 Post_Materialist4 ///
AutonomyIndex WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality WChoice ///
WVoice WDefiance_Inv_auth WDefiance_Inv_pride WDefiance_Inverse_devout WDisbelief_Inverse_religion ///
WDisbelief_Inv_rel_pers WDisbelief_Inv_rel_prac WRelativism_Inv_conform1 WRelativism_Inv_conform2 WRelativism_Inv_conform3 ///
WScepticism1_Inv_army WScepticism2_Inv_police WScepticism3_Inv_courts WAutonomy1_Indep_kid WAutonomy2_Imagin_kid ///
WAutonomy3_Obed_kid WEquality1_Gender_job WEquality2_Gender_politics WEquality3_Gender_education WChoice1_Homosex_accept ///
WChoice2_Abort_accept WChoice3_Divorce_accep WVoice1 WVoice2 WVoice3

* ---- expand keep-list
keep CountryNumeric CountryCoWNumeric CoWcountrycode_alpha Country_Alpha_2 IDcountry ///
Weight equi_weight_1000 equi_weight_1500 Pwght Region_NUTS_1 Region_NUTS_2 Region_ISO_3166_2 Region_interview ///
 Country_wave Wave country year Sex Year_birth Age  educ_age  educ_age_rec    educ_level  ///
 educ_level_ISCED        Education_country       educ_level_rec  live_parents      Employment_status chief_earner Urban_Rural Marital_status  ///
ImpFamily ImpFriends ImpLeisure ImpPolitics ImpWork ImpReligion Most_people_can_trusted ///
people_try_take_advantage people_try_take_advantage_10p SatisfactionLife freedom_choice_control Men_job_women priority_natives ///
Satis_financ_househ trust_family_b Child_home_fm woman_children_fulfilled Marriage_out_dated Woman_single child_suff_work_moth  Women_home_children Job_women_indep_b ///
housewife_fulfilling Men_better_lead University_boy_girl  happiness ///
Rel_denom_maj Rel_denom_det relig_serv Religious_person BelieveGod Believe_life_death Believe_soul often_pray relig_serv Raised_religiously relig_serv_marr relig_serv_death Religious_person /// 
Believe_hell Believe_heaven Believe_Sin importantGod  national_proud comf_strength_religion ///
Trust_neighborhood_b Trust_personally_b Trust_first_time_b Trust_another_relig_b Trust_another_nation_b ///
Lang_home Mother_immigrant Father_immigrant Respondent_immigrant Respondent_citizen ///
 Freq_neighbRobberies Freq_neighbAlcohol Freq_neighbPolice Freq_neighbRacist Freq_neighbDrug_sale ///
sec_not_much_money sec_not_out_night sec_knife_gun victim family_victim  Worries_civil_war unsafe_crime_home ///
 Employment_status  chief_earner savings ///
 Men_better_busin Immigrant_policy just_homosexuality Secure_neighb ///
Social_class_subj Social_class_subj6 Scale_incomes income_c Subjective_income3 Settlement_size Settlement_size_5 Post_Materialist12 Post_Materialist4 ///
AutonomyIndex WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality WChoice ///
WVoice WDefiance_Inv_auth WDefiance_Inv_pride WDefiance_Inverse_devout WDisbelief_Inverse_religion ///
WDisbelief_Inv_rel_pers WDisbelief_Inv_rel_prac WRelativism_Inv_conform1 WRelativism_Inv_conform2 WRelativism_Inv_conform3 ///
WScepticism1_Inv_army WScepticism2_Inv_police WScepticism3_Inv_courts WAutonomy1_Indep_kid WAutonomy2_Imagin_kid ///
WAutonomy3_Obed_kid WEquality1_Gender_job WEquality2_Gender_politics WEquality3_Gender_education WChoice1_Homosex_accept ///
WChoice2_Abort_accept WChoice3_Divorce_accep WVoice1 WVoice2 WVoice3 ///
conf_justice_courts conf_churches conf_EU conf_NATO conf_UN conf_Arab_league conf_ASEAN conf_OAU conf_NAFTA conf_AndeanPact conf_Mercorsur conf_SAARC conf_APEC conf_FCT conf_UASO conf_CARICOM conf_O_islamic_World conf_OAE conf_CCASG

tab1 Social_class_subj Social_class_subj6 Subjective_income3 


*numlabel _all , add
 
list IDcountry country in 1/20, clean

tab1 country 
tab1 country , nolabel



gen iso3 = CountryNumeric
kountry iso3, from(iso3n) to(iso3c)
gen cown=CountryNumeric
kountry cown, from(iso3n) to(cown)
*ssc install kountry

foreach var of varlist Marital_status ImpReligion Men_job_women Men_better_lead University_boy_girl Men_better_busin educ_level_rec Urban_Rural Sex  Rel_denom_maj live_parents Employment_status chief_earner savings Social_class_subj Mother_immigrant  Father_immigrant  Settlement_size{
		replace `var' = . if `var' < 0
}


tab Marital_status 
gen married = Marital_status == 1 | Marital_status == 2  if Marital_status !=.
tab married

sum ImpReligion
tab ImpReligion
sum ImpReligion
gen imp_reli = ImpReligion * (-1) + r(max) + 1

tab1 imp_reli ImpReligion

tab Men_job_women

gen Men_job_women_bin = Men_job_women == 1 if Men_job_women != .
tab1 Men_job_women  Men_job_women_bin 
tab1 Men_better_lead University_boy_girl Men_better_busin

*--- Factor of gender unequal attitudes
factor Men_better_lead University_boy_girl Men_better_busin , pcf
predict gender_ineq
kdensity gender_ineq, bwidth(0.3)
corr Men_better_lead  gender_ineq
sum gender_ineq
gen gender_inequ = gender_ineq * (-1) + r(max) + 1

tab educ_level_rec
gen edu_level = educ_level_rec
format edu_level %1.0g
tab Urban_Rural
gen rural = Urban_Rural==3 if Urban_Rural != .
tab rural Urban_Rural
drop rural
tab Settlement_size
gen rural = Settlement_size == 1 if Settlement_size != . // rural < 2000
recode Settlement_size (7 8 = 1) (nonmis = 0), gen(city)
tab rural city

*numlabel X025R, add
tab educ_level_rec
recode educ_level_rec (1 2=0) (3=1), gen(high_edu)
tab educ_level_rec high_edu

recode educ_level_rec (1=1) (nonmis=0), gen(low_edu)

recode educ_level_rec (1=1) (nonmis=0), gen(low_edu_f)
replace low_edu_f = . if Sex == 1
tab educ_level_rec low_edu_f

recode educ_level_rec (1 2=0) (3=1), gen(high_edu_f)
tab Sex
replace high_edu_f = . if Sex == 1
tab educ_level_rec high_edu_f

tab Rel_denom_maj
recode Rel_denom_maj (1 2 3 8=1) (nonmiss=0), gen(christ)
recode Rel_denom_maj (5=1) (nonmiss=0), gen(muslim)
*recode Rel_denom_maj (0=1) (nonmiss=0), gen(none)
recode Rel_denom_maj (0=1) (nonmiss=0), gen(none_m) // 2021_12_09 activate, avoid conflict with macro varname
recode Rel_denom_maj (4 6 7 9=1) (nonmiss=0), gen(other)

tab1 live_parents Employment_status  chief_earner savings

tab Social_class_subj
tab Social_class_subj, gen(subj_class)

gen save_money = savings == 1 if savings !=.
recode Sex (2=1) (1=0), gen(female)
recode Sex (1=1) (2=0), gen(male)
gen maleXchief= male * chief_earner

tab1 Mother_immigrant  Father_immigrant
gen immigrant = .
replace immigrant = 1 if Mother_immigrant ==1 | Father_immigrant == 1
replace immigrant = 0 if Mother_immigrant ==0 & Father_immigrant == 0
tab immigrant
replace immigrant = 1 if (Respondent_immigrant ==2 | Respondent_citizen == 0) & immigrant == .
replace immigrant = 0 if (Respondent_immigrant ==1 | Respondent_citizen == 1) & immigrant == .
tab immigrant


sum educ_level_rec female Age Satis_financ_househ save_money chief_earner maleXchief immigrant married imp_reli ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin gender_inequ ///
rural city  WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality

egen nmiss = rowmiss(educ_level_rec female Age Satis_financ_househ save_money chief_earner maleXchief  married imp_reli ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin  ///
rural city  WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality)
* immigrant gender_inequ
tab nmiss
*keep if nmiss == 0

sum WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality  WChoice WVoice 
egen  cult_off= rowmiss(WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality  WChoice WVoice )
tab cult_off 
 
unique _ISO3C_
keep if cult_off ==0
unique _ISO3C_

/*
foreach var of varlist WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality {
	sum `var'
	replace `var' = r(mean) if `var' == .
}
*/

unique _ISO3C_, detail
tab country  if _ISO3C_ == ""

tab CountryNumeric if _ISO3C_ == ""

replace _ISO3C_ = "RUS" if country == 643
replace _ISO3C_ = "SRB" if country == 688
replace _ISO3C_ = "GBR" if country == 909
tab Lang_home, mis

gen yr_string = year
tostring yr_string , replace
egen cnt_yr= concat(_ISO3C_ yr_string)
unique cnt_yr, detail 
*-----------------------------------------------------------
*-----------------------------------------------------------
*----------- aggregate Welzel values at country level here  
*-----------------------------------------------------------
*-----------------------------------------------------------


*-----------------------------------------------------------
*-----------------------------------------------------------
*-----------------------------------------------------------
*----------- laten class analysis MACRO here ---------------
*-----------------------------------------------------------
*-----------------------------------------------------------
*-----------------------------------------------------------
bysort  _ISO3C_ year: gen first =1 if _n ==1
tab first

* ---  correct for Serbia and Russian Federation
tab cnt_yr, mis // 2001 2006 2011 2017
tab Country_wave
tab Country_wave if cnt_yr == "1990"
tab Country_wave if cnt_yr == "1995"
tab Country_wave if cnt_yr == "1996"
tab Country_wave if cnt_yr == "2001"
tab Country_wave if cnt_yr == "2006"
tab Country_wave if cnt_yr == "2011"
tab Country_wave if cnt_yr == "2017"
tab Country_wave if cnt_yr == "2022"
replace cnt_yr = "RUS1995" if Country_wave ==  6432
replace cnt_yr = "RUS1995" if Country_wave ==  6433
replace cnt_yr = "RUS2006" if Country_wave ==  6435
replace cnt_yr = "RUS2011" if Country_wave ==  6436
replace cnt_yr = "RUS2017" if Country_wave ==  6437

replace cnt_yr = "SRB1996" if Country_wave ==  6883
replace cnt_yr = "SRB2001" if Country_wave ==  6884
replace cnt_yr = "SRB2006" if Country_wave ==  6885
replace cnt_yr = "SRB2017" if Country_wave ==  6887

replace cnt_yr = "GBR2022" if Country_wave ==  9097

replace _ISO3C_ = "GBR" if substr(cnt_yr,1,3) ==  "GBR" 
replace _ISO3C_ = "RUS" if substr(cnt_yr,1,3) ==  "RUS" 
replace _ISO3C_ = "SRB" if substr(cnt_yr,1,3) ==  "SRB" 
* --- choice and voice 
tab cnt_yr
quietly tab country if WEquality !=.
disp r(r) 
quietly tab country if WChoice != .
disp r(r) 

tab cnt_yr, mis

sum WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality WChoice WVoice gender_inequ high_edu high_edu_f low_edu low_edu_f

sort  _ISO3C_ year
bysort  _ISO3C_ year: gen eins = _n if _n == 1
* WScepticism WRelativism WDefiance
foreach var of varlist WSecular WDefiance WDisbelief WRelativism WScepticism WEmancipative WezelAutonomy WEquality WChoice WVoice gender_inequ high_edu high_edu_f low_edu low_edu_f{
	bysort  _ISO3C_ year: egen `var'_M = mean(`var') 
	}
tab year

corr WEmancipative WezelAutonomy
tab _ISO3C_ if high_edu_f_M == .

set seed 339487731
gen rand = runiform()

* -------------------- latent class analysis here ----
capture log close
log using $out\LCA_macro2023_11_27.txt, text replace // open log file here

*capture frame drop macro
*frame copy default macro
*frame macro {

preserve
keep if eins== 1
keep _ISO3C_ WSecular_M WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WEmancipative_M WezelAutonomy_M WEquality_M WChoice_M WVoice_M gender_inequ cnt_yr high_edu_M high_edu_f_M low_edu_M low_edu_f_M
set seed 12345
* WRelativism_MWScepticism_M
* WSecular_M WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WEmancipative_M WezelAutonomy_M WEquality_M 
* WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WezelAutonomy_M WEquality_M
forvalues i=7(1)11{ 
	disp "model no." `i'
	set seed 12345
  gsem ///
	(WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M <- _cons), ///
 lclass(C `i') family(gaussian) link(identity) startvalues(randompr, draws(20) seed(15) difficult) ///
emopts(iterate(30) difficult)
 est sto c`i' 
}
est stat    c7  c8 c9 c10 c11

capture matrix drop test
capture drop test* AIC BIC LCA_df n_classes
capture drop test1 

est stat    c7  c8 c9 c10 c11
matrix test=r(S)
matrix list test

svmat test
ren test5 AIC
ren test6 BIC
ren test4 LCA_df
sort LCA_df
gen n_classes= _n +6  if _n <=8 // check above
lab var n_classes "no. of latent profiles (classes)"
*drop if n_classes < 2
*sort n_classes
line AIC BIC n_classes if _n <=5, xscale(range(7(1)11)) xlabel(7(1)11)  
 graph save "Graph" $graph\Graph_LCA_EDU_elbow_2025.gph, replace
 graph export  $graph\Graph_LCA_EDU_elbow_2025.wmf, replace
* -- 2, 3 or 4
*drop test1 -n_classes
*matrix drop test 

*c3 c4 c5 c7 c8 c9 c10 c11 c8 c9
restore


preserve
keep if eins== 1
keep _ISO3C_ WSecular_M WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WEmancipative_M WezelAutonomy_M WEquality_M WChoice_M WVoice_M gender_inequ cnt_yr high_edu_M high_edu_f_M low_edu_M low_edu_f_M
set seed 12345
gsem ///
(WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M    <- _cons), ///
 lclass(C 8) family(gaussian) link(identity) startvalues(randompr, draws(20) seed(15) difficult) ///
emopts(iterate(30) difficult) // logit
 estat lcgof
 est sto c_macro8 // konvergiert noch, check weight after option ,
  estat lcgof

* ----------------------------
* ----------------------------
* -- here the description ----
* ----------------------------
* ----------------------------
 
sum WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M, sep(0)
fsum WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M
 fsum WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M, f(10.3) s( mean sd min max )
*sum W*, sep(0)
estat lcmean, nose
estat lcprob , nose


est stat  c7 c8 c9 c10 c11

*-- predict class membership
predict cpostmacro*, classposteriorp
egen max = rowmax(cpostmacro*)
generate predclassmacro = 1 if cpostmacro1==max
replace  predclassmacro = 2 if cpostmacro2==max
replace  predclassmacro = 3 if cpostmacro3==max
replace  predclassmacro = 4 if cpostmacro4==max
replace  predclassmacro = 5 if cpostmacro5==max
replace  predclassmacro = 6 if cpostmacro6==max
replace  predclassmacro = 7 if cpostmacro7==max
replace  predclassmacro = 8 if cpostmacro8==max
*replace  predclassmacro = 9 if cpostmacro9==max
sum cpostmacro*
tab predclassmacro
*descr
bysort  predclassmacro: tab cnt_yr

log close





/*margins, predict(classpr class(1)) ///
predict(classpr class(2)) ///
predict(classpr class(3)) ///
predict(classpr class(4)) ///
predict(classpr class(5)) ///
predict(classpr class(6)) ///
predict(classpr class(7)) ///
predict(classpr class(8)) ///
predict(classpr class(9)) 
marginsplot, xtitle("") ytitle("") ///
xlabel(1 "Class 1" 2 "Class 2" 3 "Class 3" 4 "Class 4" 5 "Class 5" 6 "Class 6"  7 "Class 7"  8 "Class 8"   9 "Class 9") ///
title("Predicted Latent Class Probabilities with 95% CI")
*/

/*
lab var gender_inequ "gender inequality"
lab var cpostmacro1 "prob. strictly religious, collectivistic"
lab var WDisbelief_M "disbelief"
lab var WDisbelief_M "disbelief"
lab var WEquality_M "equality"
*/

renvars WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M _ISO3C_, postfix(_macro)

* WDefiance	WDisbelief	WRelativis	WScepticis	   WChoice	 WEquality	    WVoice	WezelAuton



keep cnt_yr cpostmacro1-predclassmacro WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M  WVoice_M WezelAutonomy_M _ISO3C__macro
save  $data\macro2022.dta , replace
saveold  $data\macro_old2022.dta , replace version(12)

restore 

save $data\zwischen2025.dta, replace

use  $data\macro2022.dta, clear
sort cnt_yr
tab predclassmacro
bysort  predclassmacro: tab cnt_yr








*-----------------------------------------------------------
*-----------------------------------------------------------
*-----------------------------------------------------------
*----------- multilevel  analysis here ---------------------
*-----------------------------------------------------------
*-----------------------------------------------------------
*-----------------------------------------------------------
*tab1 educ_level  educ_level_rec  edu_level  edu_level_bin  
/* page 21 in Joint EVS/WVS 2017-2021
Dataset
For the recoded version, three categories are created:
- Lower level: ISCED 2011 levels 0-2
- Middle level: ISCED 2011 levels 3-4
- Upper level: ISCED 2011 levels 5-8.
*/

* --- later after multilevel model: correlation of random slope-size with 
* --- cluster probability of "unequal" cluster
clear all

/*
global out "E:\projekte\a5\WVS\out"
global graph "E:\projekte\a5\WVS\graphs"
global data "E:\projekte\a5\WVS\data"
global datac "E:\projekte\a5\WVS\data"
*/
global data "https://www.barkhof.uni-bremen.de/~mwindzio"
global out "c:\temp\WVS\out"
global graph "c:\temp\WVS\graphs"
global datac "c:\temp\WVS\data"


capture frames reset // delete all frames, if there are any
*cd E:\projekte\worldvalue\ 
use $data/zwischen2025.dta, clear

* --- merge below
*merge m:1 cnt_yr using $data\macro2022.dta
*descr educ_age	educ_age_rec	educ_level	educ_level_ISCED	Education_country	educ_level_rec	live_parents	Employment_status

frame create  macro_dat // crate frame
frame macro_dat: use https://www.barkhof.uni-bremen.de/~mwindzio/macro2022.dta // read data set into frame
*frame create zwischen
*frame zwischen: use  zwischen.dta
frames dir // which frames are there
frame macro_dat: descr
*frame zwischen: descr

* ---- for plotting map: 		1. modal frequency of country accross cluster
* -----							2. random number to randomly assign ambigous cases 

frame macro_dat: descr
frame macro_dat: sort cnt_yr
frame macro_dat: list _ISO3C_ cnt_yr W* predclassmacro, clean
* --- take the modal value (the most frequent) of class membership
frame macro_dat: bysort _ISO3C_: egen maxISO = mode(predclassmacro)

frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO, clean
* -- generate random number to assign ambigous country-years
frame macro_dat: set seed 1234
frame macro_dat: gen randnr= runiform()
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO randnr, clean
frame macro_dat: gen p_old= predclassmacro

frame macro_dat: bysort _ISO3C_: egen maxrnr=max(randnr)
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO randnr maxrnr, clean
frame macro_dat: replace maxISO = predclassmacro if randnr == maxrnr & maxISO == .
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO randnr maxrnr, clean
frame macro_dat: bysort _ISO3C_ maxrnr: egen maxISO_ = max(maxISO)
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO randnr maxrnr maxISO_, clean
frame macro_dat: replace maxISO = maxISO_ if maxISO == .
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro maxISO randnr maxrnr maxISO_, clean
frame macro_dat: descr
frame macro_dat: list _ISO3C_ cnt_yr predclassmacro p_old maxISO  cpostmacro1-cpostmacro3, clean

frame macro_dat: frame put  _ISO3C_ cnt_yr predclassmacro p_old maxISO  cpostmacro1-cpostmacro8, into(macro_data_plot)
frame macro_data_plot: bysort _ISO3C_: gen e=1 if _n == 1
frame macro_data_plot: list _ISO3C_ cnt_yr predclassmacro maxISO  cpostmacro1-cpostmacro3 e, clean
frame macro_data_plot: keep if e==1
frame macro_data_plot: list _ISO3C_ cnt_yr predclassmacro maxISO  cpostmacro1-cpostmacro3 e, clean
frame macro_data_plot: keep _ISO3C_ cnt_yr predclassmacro maxISO  cpostmacro1-cpostmacro8 

* ---- write macro data to plot in R
frame macro_data_plot: save $datac\macro_data_plot_2025.dta, replace
frame macro_data_plot: saveold $datac\macro_data_plot12_2023.dta, replace version(12)
frame macro_data_plot: saveold $datac\macro_data_plot09_2025.dta, replace version(12)
frame macro_data_plot: descr 

frame create macro_m
frame macro_m: use $datac\macro_data_plot_2025.dta
frame macro_m: descr
frame macro_m: tab predclassmacro
frame macro_m: tab _ISO3C__macro 


frames dir
capture log close
log using $out\countries_by_cluster2023_11_27.txt, text replace // open log file here
frame macro_dat: descr
*frame macro_dat: tab _ISO3C__macro
frame macro_dat: bysort predclassmacro: tab cnt_yr
frame macro_dat: tab predclassmacro
frame macro_dat: disp r(r)
log close
*frame zwischen: descr
* --- prepare macro dataset for plots, one row per country, based on maxISO, save this frame as a data set
* --- but keep the rest to merge to macro data

* --- merge macro_dat selected vars to micro dat. Only W*_M predclassmacro maxISO
*frame macro_dat: foreach var of varlist {
*    
*}
*frlink m:1 countyid, frame(txcounty)

*--- merge frame 
frame macro_dat: ren _ISO3C__macro _ISO3C__
frame macro_dat: keep _ISO3C__ cnt_yr cpostmacro1-cpostmacro8 predclassmacro
frame macro_dat: save $datac\macro_m.dta, replace
frame macro_dat: descr

merge m:1  cnt_yr  using $datac\macro_m.dta // zwischen is defined as "master frame"
* frame change zwischen // defines current frame as data set
* - merge macro_data here
capture drop _merge
 tab  country if _ISO3C_ == "MKD" 
 tab  country if _ISO3C_ == "PSE" 
 tab  country if _ISO3C_ == "TWN" 
frame create reli
*frame reli:   use E:\projekte\a5\WVS\data\religions_gdp.dta
frame reli:   use $datac\religions_gdp.dta
frame reli: descr
frame drop reli
tab _ISO3C_

*merge m:1 _ISO3C_ using E:\projekte\a5\WVS\data\religions_gdp.dta
merge m:1 _ISO3C_ using $datac\religions_gdp.dta
tab _ISO3C_ if _merge == 1
drop if _merge == 2
drop _merge

replace muslims =  33.3 if _ISO3C_ == "MKD" 
replace christians = 65.4 if _ISO3C_ == "MKD" 
replace none = 1.4 if _ISO3C_ == "MKD" 
replace otherReligions = 100 - 33.3 - 65.4 - 1.4 if _ISO3C_ == "MKD"  
replace hindus  = 0  if _ISO3C_ == "MKD"
replace buddhists = 0  if _ISO3C_ == "MKD"
replace folkReligions = 0  if _ISO3C_ == "MKD"
replace jews = 0  if _ISO3C_ == "MKD"
replace gdp2010 = 4542  if _ISO3C_ == "MKD"

replace muslims =  2 if _ISO3C_ == "TWN" 
replace christians = 5.8 if _ISO3C_ == "TWN" 
replace none = 13.3 if _ISO3C_ == "TWN" 
replace otherReligions = 15.5 if _ISO3C_ == "TWN"  
replace hindus  = 0  if _ISO3C_ == "TWN"
replace buddhists = 21.2  if _ISO3C_ == "TWN"
replace folkReligions = 43.8  if _ISO3C_ == "TWN"
replace jews = 0  if _ISO3C_ == "TWN"
replace gdp2010 = 19181  if _ISO3C_ == "TWN"

replace muslims =  93 if _ISO3C_ == "PSE" 
replace christians = 6 if _ISO3C_ == "PSE" 
replace none = 0 if _ISO3C_ == "PSE" 
replace otherReligions = 3 if _ISO3C_ == "PSE"  
replace hindus  = 0  if _ISO3C_ == "PSE"
replace buddhists = 0  if _ISO3C_ == "PSE"
replace folkReligions = 0  if _ISO3C_ == "PSE"
replace jews = 0  if _ISO3C_ == "PSE"
replace gdp2010 = 2557  if _ISO3C_ == "PSE"

replace gdp2010 = gdp2010 / 1000

sum muslims christians none otherReligions hindus buddhists folkReligions jews

recode edu_level (3=1) (nonmiss=0), gen(edu_level_bin)
tab edu_level edu_level_bin

lab var male "male, 1=yes, 0=female"
lab var immigrant "immigrant, 1=yes, 0=no"
lab var Age "age in years"
lab var Satis_financ_househ "satisf. household finances, 1=yes, 0=no"
lab var save_money "family could save money last year, 1=yes, 0=no"
lab var chief_earner "respondent is chief earner, 1=yes, 0=no"
lab var maleXchief "respondent is chief earner X male"
lab var married "respondent is married, 1=yes, 0=no"
lab var imp_reli "importance of religion, 1=not at all; 4=very"
lab var subj_class1 "upper class"
lab var subj_class2 "upper middle class"
lab var subj_class3 "lower middle class"
lab var subj_class4 "Working class"
lab var subj_class5 "lower class"
lab var christ  "relig.: Christian"
lab var muslim "relig.: Muslim"
lab var other "relig.: Other"
lab var none_m "relig.: None"
lab var Men_job_women_bin "men more right to job when jobs scarce"
lab var gender_inequ "gender inequality index"
lab var rural "area: rural"
lab var city "area: city"

lab var gdp2010 "GDP / cap. in 2010"
lab var muslims "% Muslims"
lab var christians "% Christians"
lab var none "% no relig. affiliat."

forvalues i=1(1)8{
	disp " ====>  LC no. " `i'
	tab _ISO3C__ if predclassmacro == `i'
}



bysort cnt_yr: gen e=1 if _n==1
tab e 
bysort  predclassmacro: tab cnt_yr if e==1
tab predclassmacro if e==1


* -------------------------------------------------
* -------------------------------------------------
* -------------------------------------------------
* ---- go ahead: distributions, +/- one sd, as in socialism paper
* -------------------------------------------------
* -------------------------------------------------
* -------------------------------------------------
global LPA_vars "WDefiance_M WDisbelief_M WRelativism_M WScepticism_M WChoice_M WEquality_M WVoice_M WezelAutonomy_M"
sum $LPA_vars if e==1, sep(0)
fsum $LPA_vars if e==1
by  predclassmacro: sum $LPA_vars, sep(0)

 di "$LPA_vars"
sum  $LPA_vars
 
preserve
capture drop $LPA_vars_bin
keep if e==1
by  predclassmacro: sum $LPA_vars , sep(0) 
tab predclassmacro
list predclassmacro

// adjust no. clusters here
forvalues i=1(1)8{
	disp "latent cluster no. `i'"  
	sum $LPA_vars if predclassmacro== `i', sep(0) 
	}
capture drop cluster 

gen cluster = _n if _n <= 8 // adjust no. clusters here
* --- generate mean value of var for each cluster => required for description of clusters
foreach var of varlist $LPA_vars{
		gen `var'_m=.
		sum(`var')
		gen `var'thresh=r(mean)+r(sd) if _n==1
				
	forvalues i=1(1)8{ // adjust no. clusters here
		disp "latent cluster no. `i'"  
		sum `var' if predclassmacro== `i', sep(0)
		replace `var'_m = r(mean) if _n ==`i' // means of var of countries within clusters 
		*replace `var'_sd = r(sd) if _n ==`i'
	} 
}
save $datac/blick1.dta, replace
fsum $LPA_vars
 di "$LPA_vars"
global LPA_vars_m "WDefiance_M_m WDisbelief_M_m WRelativism_M_m WScepticism_M_m WChoice_M_m WEquality_M_m WVoice_M_m WezelAutonomy_M_m"
* ----  generate categorical vars here, depending on relatively low or high values of var, relative to overall mean of var
foreach var of varlist $LPA_vars_m{
	gen `var'_bin = 0 if _n <=8 // adjust no. clusters here
	sum `var'
	disp r(mean)
	
	replace `var'_bin = -1 if `var' < (r(mean) - 0.25*r(sd)) & _n <=8 // adjust no. clusters here
	replace `var'_bin = -2 if `var' < (r(mean) - 0.5*r(sd))	 & _n <=8 // adjust no. clusters here
	replace `var'_bin = -3 if `var' < (r(mean) - r(sd)) & _n <=8 // adjust no. clusters here
	
	replace `var'_bin = 1 if `var' > (r(mean)  + 0.25*r(sd)) & _n <=8 // adjust no. clusters here
	replace `var'_bin = 2 if `var' > (r(mean)  + 0.5*r(sd))  & _n <=8 // adjust no. clusters here
	replace `var'_bin = 3 if `var' > (r(mean)  + r(sd))	& _n <=8 // adjust no. clusters here
	disp r(mean)+ r(sd)
	kdens `var'
	} 
global LPA_vars_bin "WDefiance_M_m_bin WDisbelief_M_m_bin WRelativism_M_m_bin WScepticism_M_m_bin WChoice_M_m_bin WEquality_M_m_bin WVoice_M_m_bin WezelAutonomy_M_m_bin"
list cluster $LPA_vars_bin in 1/8, clean // adjust no. clusters here

by  predclassmacro: sum $LPA_vars , sep(0) 
sum  $LPA_vars
save $datac/blick2.dta, replace

log using $out\cluster_labeling.txt, text replace
list cluster $LPA_vars_bin in 1/8, clean // adjust no. clusters here
log close
restore

* -------------------------------------------------
* ---------------- end   -----------------------
* -------------------------------------------------

bysort  predclassmacro: tab cnt_yr if e==1
drop e
lab var predclassmacro "cultural sphere country level" 
lab def predclassmacro ///
 1 "I. reli., -emanc., most. Musl." ///
 2 "II. secular, -emanc., f. soci. , legit. S." ///
 3 "III. reli., collec., illegit. S." ///
 4 "IV. secular, slightly WEIRD, East Asian, Baltic" ///
 5 "V. equal., WEIRD European"   ///
 6 "VI. secular-liberal, Anglo-Saxon and Catholic" ///
 7 "VII. religious, collec. America, Catholic and Africa" ///
 8 "VIII. secular, -emanc., illegit. S."  
 
lab val predclassmacro predclassmacro



* ---- here generate dummies 
tab predclassmacro, gen(cult_macro)
*tab predclass, gen(cult_micro)
tab predclassmacro
tab _ISO3C__

tab1 Men_job_women University_boy_girl


sum University_boy_girl
gen University_boy_girl_agree = -University_boy_girl + r(max) + 1

tab1  University_boy_girl University_boy_girl_agree

sum housewife_fulfilling
recode housewife_fulfilling (-1 = 2.5) (-5 -4 -2 =.), gen(housewife_fulfilling_rec)
tab housewife_fulfilling housewife_fulfilling_rec, mis

quietly sum housewife_fulfilling_rec
replace housewife_fulfilling_rec = -housewife_fulfilling_rec + r(max) + 1
tab1 housewife_fulfilling housewife_fulfilling_rec

lab var housewife_fulfilling_rec "being housewife is fulfilling"

lab var cult_macro1 "religious, low emanc., most. Musl."
lab var cult_macro2 "secular, low emanc., Asian f. socialist"
lab var cult_macro3 "religious, collec., illegit. State"
lab var cult_macro4 "slightly WEIRD (East Asian/Baltic)"
lab var cult_macro5 "WEIRD European"
lab var cult_macro6 "secular-liberal, Anglo-Saxon/Catholic Voice"
lab var cult_macro7 "religious, collec. America, Catholic and Africa"
lab var cult_macro8 "secular, low emanc., f. socialist, illegit. State"


lab var cpostmacro1 "religious, low emanc., most. Musl."
lab var cpostmacro2 "secular, low emanc., Asian f. socialist"
lab var cpostmacro3 "religious, collec., illegit. State"
lab var cpostmacro4 "slightly WEIRD (East Asian/Baltic)"
lab var cpostmacro5 "WEIRD European"
lab var cpostmacro6 "secular-liberal, Anglo-Saxon/Catholic Voice"
lab var cpostmacro7 "religious, collec. America, Catholic and Africa"
lab var cpostmacro8 "secular, low emanc., f. socialist, illegit. State"


*--- cross-nested model below
sum educ_level_rec  male Age Satis_financ_househ save_money chief_earner maleXchief married imp_reli ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin  ///
rural city


* --------------------------------------------
* --------------------------------------------
* ------------ dependent variables -----------
* --------------------------------------------
* --------------------------------------------

tab1 live_parents educ_level_rec University_boy_girl woman_children_fulfilled housewife_fulfilling
tab Education_country

tab1 Trust_neighborhood_b Trust_personally_b Trust_first_time_b Trust_another_relig_b Trust_another_nation_b Secure_neighb
tab1 Most_people_can_trusted people_try_take_advantage

tab1 Freq_neighbRobberies Secure_neighb

recode woman_children_fulfilled  (1=1) (0 -1 = 0) (else=.), gen(woman_children_fulfilled_bin)
tab woman_children_fulfilled woman_children_fulfilled_bin

tab1 Men_better_busin Men_better_lead

/*meologit educ_level_rec  male Age immigrant Satis_financ_househ save_money chief_earner maleXchief married imp_reli ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin  ///
rural city ///
cult_macro1 cult_macro2 cult_macro3 cult_macro4 cult_macro5 ///
|| _all: R.year || _ISO3C_:  male , cov(uns) diff  // startgrid(8)noestimatestartgrid(.001 .008 .047 .016) ||  cnt_yr: cult_micro1 cult_micro2 cult_micro3 cult_micro4 cult_micro5 */
*/

sum female if e(sample)
gen fem_centr = female - r(mean)
tab female fem_centr, mis

gen femaleXchief =  female * chief_earner
lab var femaleXchief "female X chief earner"
tab Social_class_subj  

sum cpostmacro1 cpostmacro2 cpostmacro3 cpostmacro4 cpostmacro5 cpostmacro6 cpostmacro7 cpostmacro8 



* --------------------
* ----- low_edu ------
* --------------------
est drop _all
capture log close
capture drop fem_centr femaleXchief cult_macro1Xfemale cult_macro2Xfemale cult_macro4Xfemale cult_macro5Xfemale cult_macro6Xfemale cult_macro7Xfemale cult_macro8Xfemale 
est drop _all
log using $out\ML_logit_2023_11_27.txt, text replace
** immigrant

sum low_edu female Age immigrant Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro1 cult_macro2 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city

sum Age
replace Age = r(mean) if Age < 0
sum Satis_financ_househ
replace Satis_financ_househ = round(r(mean)) if Satis_financ_househ < 0

logit low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cpostmacro1 cpostmacro2 cpostmacro3 cpostmacro4  cpostmacro6 cpostmacro7 cpostmacro8 gdp2010 muslims christians none ///
rural city

logit low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro1 cult_macro2 cult_macro3 cult_macro4  cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city

tab cnt_yr if e(sample)
disp r(r)

tab _ISO3C_ if e(sample)
disp r(r)

tab year if e(sample)
disp r(r)

tab predclassmacro if e(sample)

sort  _ISO3C__

ologit University_boy_girl_agree low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro1 cult_macro2 cult_macro3 cult_macro4  cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city

ologit  housewife_fulfilling_rec  low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city

logit  low_edu  female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city

sum low_edu  female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city if _ISO3C__ == "DEU"

sum low_edu  female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none ///
rural city if _ISO3C__ == "ALB"

* --- country list for Fabian
tab _ISO3C__ 
tab _ISO3C__ if e(sample)
disp r(r)
gen drin = 0
replace drin = 1 if e(sample)
tab drin, mis
bysort _ISO3C__: egen drin_ = max(drin)
bysort _ISO3C__: gen en = 1 if _n == 1
preserve
keep if en == 1 & drin_ == 1
keep _ISO3C__ CountryCoWNumeric
order _ISO3C__ CountryCoWNumeric
export excel using $datac/country_set_models_NEW.xlsx, replace
restore

list _ISO3C__ CountryCoWNumeric if en == 1 & drin_ == 1, clean

/*
gen cult_macro1Xfemale = cult_macro1*female
gen cult_macro2Xfemale = cult_macro2*female
gen cult_macro3Xfemale = cult_macro3*female
gen cult_macro4Xfemale = cult_macro4*female
gen cult_macro5Xfemale = cult_macro5*female
gen cult_macro6Xfemale = cult_macro6*female
gen cult_macro7Xfemale = cult_macro7*female
gen cult_macro8Xfemale = cult_macro8*female
*/

* -----------------------------------------------------------
* -----------------------------------------------------------
* -----------------------------------------------------------
* ---- adjust data set here for socialism paper only --------
* -----------------------------------------------------------
* -----------------------------------------------------------
* -----------------------------------------------------------
tab _ISO3C__
*drop if _ISO3C__ == "AND" |_ISO3C__ == "SRB" |_ISO3C__ == "VNM" |_ISO3C__ == "RUS" |_ISO3C__ == "BIH" // SGP Singapore
tab _ISO3C__

bysort CountryNumeric: gen e= 1 if _n == 1
 
preserve
 import excel $datac\country_set_models_NEW_socialist.xlsx, clear // NA to . and conver to nummeric
 replace C = "" if C == "NA"
 encode C, gen(socialist)
 label drop socialist
 tab socialist ,mis
  tab socialist ,mis nolabel
 replace socialist = socialist - 1 
  tab socialist ,mis nolabel
  renvars A B / iso3 cntry
 bysort iso3: gen e=_n == 1
 keep if e==1
 gen _ISO3C__ = iso3
 drop e iso3 C
 save $datac\country_set_socialist.dta, replace
restore 

merge m:1 _ISO3C__ using $datac\country_set_socialist.dta
tab _ISO3C__ if _merge == 1
tab _ISO3C__  _merge


list CoWcountrycode_alpha CountryNumeric if e==1, clean
gen country_Iso = CoWcountrycode_alpha

gen soc = socialist

tab _ISO3C__ soc
lab var soc "former socialist cntry."


gen socXfem = soc * female

logit low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none soc ///
rural city
* ---- centering of probabilities
foreach var of varlist cpostmacro1 cpostmacro2 cpostmacro3 cpostmacro4 ///
cpostmacro5 cpostmacro6 cpostmacro7 cpostmacro8{
	sum `var' if e(sample)
	gen c`var' = `var'- r(mean) if e(sample)
	corr c`var' `var'
}
sum ///
ccpostmacro1 ccpostmacro2 ccpostmacro3 ccpostmacro4 ///
ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 if e(sample)

lab var ccpostmacro1 "1. religious, low emanc., most. Musl."
lab var ccpostmacro2 "2. secular, low emanc., Asian f. socialist"
lab var ccpostmacro3 "3. religious, collec., illegit. State"
lab var ccpostmacro4 "4. slightly WEIRD (East Asian/Baltic)"
lab var ccpostmacro5 "5. WEIRD European"
lab var ccpostmacro6 "6. secular-liberal, Anglo-Saxon/Catholic Voice"
lab var ccpostmacro7 "7. religious, collec. America, Catholic and Africa"
lab var ccpostmacro8 "8. secular, low emanc., f. socialist, illegit. State"

* ---------------------------------------------------------------------------
* --------------------------- here main model with probabilities ------------
* ---------------------------------------------------------------------------






/*
melogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto mc
esttab mc using $out\cross_cl_prob_2025_05_07.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")


capture log close
log using $out\ML_logit_2025_05_07.txt, text replace

* ---- models here based on class category and not on class probability !!

logit low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8 gdp2010 muslims christians none soc ///
rural city

tab year if e(sample)
disp r(r)

melogit low_edu i.female  i.predclassmacro  if e(sample) ///
|| _all: R.year || _ISO3C_:   ||  cnt_yr: female, cov(ind) diff  
est sto m0

logit low_edu i.female  i.predclassmacro  if e(sample)
fitstat

melogit low_edu  i.female##i.predclassmacro   if e(sample) ///
|| _all: R.year || _ISO3C_:   ||  cnt_yr: female, cov(ind) diff  
est sto m1
*xtlogit low_edu  i.female##i.predclassmacro   if e(sample) , i(CountryNumeric) diff // cov(uns)
*r2_mz
logit low_edu  i.female##i.predclassmacro   if e(sample)
fitstat

melogit low_edu   ///
i.female##i.predclassmacro  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m2
*xtlogit low_edu  i.female##i.predclassmacro gdp2010 muslims christians none ///
*rural city  if e(sample) , i(CountryNumeric) diff // cov(uns)
*r2_mz
logit low_edu  i.female##i.predclassmacro gdp2010 muslims christians none ///
rural city soc if e(sample) 
fitstat


melogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m3
*xtlogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
*subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
*i.female##i.predclassmacro  ///
*  gdp2010 muslims christians none ///
*rural city  if e(sample) , i(CountryNumeric) diff // cov(uns)
*r2_mz

logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
  gdp2010 muslims christians none  soc  ///
rural city  if e(sample) 
fitstat

melogit low_edu i.female##i.soc Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
cult_macro2 cult_macro3 cult_macro4 cult_macro5 cult_macro6  cult_macro7  cult_macro8  ///
  gdp2010 muslims christians none    ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m4

logit low_edu i.female##i.soc Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
  gdp2010 muslims christians none    ///
rural city    if e(sample)
fitstat


melogit low_edu i.female##i.soc Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
  gdp2010 muslims christians none    ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m5
esttab m5  using $out\cross_M5_2025_05_07.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
*fem_centr


esttab m0 m1  m2 m3 m4 m5 using $out\cross_cl_models_2025_05_07.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")

log close
* transform(ln*: exp(@) exp(@) at*: tanh(@) (1-tanh(@)^2))
*m2 m3 m4
corr cult_macro1 cult_macro2 cult_macro3 cult_macro4 cult_macro5 ///
 if e(sample)
*/
 
*---------------------------------------------------
*--------------------------------------------------- 
*------- graphs ------------------------------------
*---------------------------------------------------
*---------------------------------------------------  

logit low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.predclassmacro gdp2010 muslims christians none soc ///
rural city

/**
melogit low_edu female Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
   if e(sample) ///
|| _ISO3C_:  female , cov(ind) diff  
est sto mm
esttab mm  using $out\models_plot_EB_slope_female_2025_05_07.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")

sort _ISO3C_ year
capture drop randEff* randEffses* pickone

* ---- extremely time-consuming for cross-nested random effects

predict randEff* , reffects reses(randEffses*) // random intercept
descr randEff*
sum randEff*

keep if e(sample)
egen pickone = tag(_ISO3C_)
sort randEff1
generate randEff_rank = sum(pickone) 
serrbar randEff1 randEffses1  randEff_rank if pickone==1 , scale(1.96) yline(0) mvopts(mlabel(cnt_yr) )  ///
xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white))
tab pickone




serrbar randEff1 randEffses1  randEff_rank if pickone==1 & randEff_rank < 18, scale(1.96) yline(0) ///
 mvopts(mlabel(_ISO3C_) msize(large) mlabsize(medium) mlabposition(12) mlabcolor(gray) mlabgap(10) mlabangle(45)) ///
 xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white)) ///
 ylabel(-0.8(.2)1.6, glcolor(white )labsize(4) ) xlabel(0(5)18, labsize(4)) msymbol(none none ) xtitle(" ") ytitle(" ") 
graph export $graph\serrbar_u1_female_COND_01_25.wmf,  as(wmf) replace  
 
 
 serrbar randEff1 randEffses1  randEff_rank if pickone==1 & randEff_rank > 18 & randEff_rank <= 50, scale(1.96) yline(0) ///
 mvopts(mlabel(_ISO3C_) msize(large) mlabsize(medium) mlabposition(12) mlabcolor(gray) mlabgap(10) mlabangle(45)) ///
 xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white)) ///
  ylabel(-0.8(.2)1, glcolor(white )labsize(4) ) xlabel(25(5)55, labsize(4)) msymbol(none none ) xtitle(" ") ytitle(" ") 
graph export $graph\serrbar_u1_female_COND_30_55.wmf,  as(wmf) replace  
 
 
serrbar randEff1 randEffses1  randEff_rank if pickone==1 & randEff_rank > 50 & randEff_rank <= 70, scale(1.96) yline(0) ///
 mvopts(mlabel(_ISO3C_) msize(large) mlabsize(medium) mlabposition(12) mlabcolor(gray) mlabgap(10) mlabangle(45)) ///
 xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white)) ///
  ylabel(-0.8(.2)1, glcolor(white )labsize(4) ) xlabel(, labsize(4)) msymbol(none none ) xtitle(" ") ytitle(" ") 
graph export $graph\serrbar_u1_female_COND_55_80.wmf,  as(wmf) replace  
 
serrbar randEff1 randEffses1  randEff_rank if pickone==1 & randEff_rank > 70 , scale(1.96) yline(0) ///
 mvopts(mlabel(_ISO3C_) msize(large) mlabsize(medium) mlabposition(12) mlabcolor(gray) mlabgap(10) mlabangle(45)) ///
 xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white)) ///
  ylabel(-0.80(.2)1.6, glcolor(white )labsize(4) ) xlabel(70(5)85, labsize(4)) msymbol(none none ) xtitle(" ") ytitle(" ") 
graph export $graph\serrbar_u1_female_COND_80.wmf,  as(wmf) replace  
 
 
*margins female, at(predclassmacro==1) at(predclassmacro==2) at(predclassmacro==3) at(predclassmacro==4) ///
*							at(predclassmacro==5) at(predclassmacro==6) at(predclassmacro==7) at(predclassmacro==8) nose

* --- think about single level R2 => done
*/

* ---- go ahead here

tab housewife_fulfilling_rec
tab housewife_fulfilling_rec housewife_fulfilling
* --- reverse, higher values are more traditional
tab Men_better_lead
sum Men_better_lead
gen Men_better_lead_ = -Men_better_lead + r(max) + 1
tab Men_better_lead Men_better_lead_

* --- reverse, higher values are more traditional
tab Men_better_busin
sum Men_better_busin
gen Men_better_busin_ = -Men_better_busin + r(max) + 1
tab Men_better_busin Men_better_busin_

* Men_job_women_bin
logit low_edu   female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city 
  
ologit Men_better_busin_ female low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city 
  fitstat
ologit Men_better_lead_ female low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city 
  fitstat


tab _ISO3C_ soc  if e(sample)
disp r(r)

tab _ISO3C_ soc  if e(sample) & soc == 0
disp r(r)

tab _ISO3C_ soc  if e(sample) & soc == 1
disp r(r)

tab e  if e(sample)
* ---------------------------------------------------------------------------
* --------------------------- here main model with probabilities ------------
* ---------------------------------------------------------------------------

capture log close
log using $out\cross_cl_prob_ALL_2025_09_16.txt, text replace // replace append 

logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  

quietly tab year if e(sample)
disp r(r)
quietly tab _ISO3C_ if e(sample)
disp r(r)
quietly tab cnt_yr if e(sample)
disp r(r)


ologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 

quietly tab year if e(sample)
disp r(r)
quietly tab _ISO3C_ if e(sample)
disp r(r)
quietly tab cnt_yr if e(sample)
disp r(r)

ologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  

quietly tab year if e(sample)
disp r(r)
quietly tab _ISO3C_ if e(sample)
disp r(r)
quietly tab cnt_yr if e(sample)
disp r(r)

ologit Men_better_lead_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 

quietly tab year if e(sample)
disp r(r)
quietly tab _ISO3C_ if e(sample)
disp r(r)
quietly tab cnt_yr if e(sample)
disp r(r)


capture log close

* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* -------------- here the models   -----------------------------------------
* -------------- all three combined ----------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------

capture log close
log using $out\cross_cl_prob_ALL_2025_05_12.txt, text replace // replace append 


logit low_edu female Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat
melogit low_edu female Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none  ///
rural city   ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto low_edu

logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat
melogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto low_edu_int

ologit University_boy_girl_agree female low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city 
  fitstat
meologit University_boy_girl_agree female low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city  ///
|| _ISO3C_:   female , cov(ind) diff  // || _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  

est sto uni // Men_job_women_bin

ologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none rural city 
  fitstat
meologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none rural city  /// 
|| _ISO3C_:   female , cov(ind) diff  // || _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff 
est sto uni_int // Men_job_women_bin

ologit Men_better_busin_   female low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat
meologit Men_better_busin_   female low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none  ///
rural city   ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  iterate(12) 
est sto wife

ologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat
meologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city   ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff   iterate(12) 
est sto wife_int
* if  e(sample)


esttab low_edu  low_edu_int uni uni_int wife wife_int using $out\cross_cl_prob_ALL_2025_05_12.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
esttab  uni uni_int  using $out\cross_cl_prob_UNI_2025_05_12.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
log close


* -----------------------------
* -----------------------------
* -- Bayesian -----------------
* -----------------------------
* -----------------------------

capture log close
log using $out\cross_cl_prob_Bayesian_2025_08_28.txt, text replace // replace append 

set seed 12345


logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat


* -- bayes, dryrun -> gives parameter names, required for diagnostics //thinning(100)
bayes , saving($out\low_edu, replace) thinning(5) : /// 
meologit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) 

bayesstats summary, clevel(95)
bayesstats summary, clevel(99)
bayesstats summary, clevel(99.9)


foreach var of varlist Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
	subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other  none{
	bayesgraph trace low_edu:`var'
	graph export $graph\low_edu`var'.wmf, replace 
}
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"
local len_x : word count $traces
di `len_x'
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"

forvalues i=1(1)`len_x'{
	local j: word `i' of `traces'
	bayesgraph trace low_edu:`j'
	graph export $graph\low_edu_inter`i'.wmf, replace // i is just the number of the cultural sphere
}


ologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none rural city 
  fitstat
gen uni_BG=University_boy_girl_agree
* -- bayes, dryrun -> gives parameter names, required for diagnostics //thinning(100)
bayes , saving($out\low_edu, replace) thinning(5) : /// 
meologit uni_BG low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) 

bayesstats summary, clevel(95)
bayesstats summary, clevel(99)
bayesstats summary, clevel(99.9)


foreach var of varlist low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
	subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other  none{
	bayesgraph trace uni_BG:`var'
	graph export $graph\University_boy_girl_agree`var'.wmf, replace 
}
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"
local len_x : word count $traces
di `len_x'
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"

forvalues i=1(1)`len_x'{
	local j: word `i' of `traces'
	bayesgraph trace uni_BG:`j'
	graph export $graph\University_boy_girl_agree_inter`i'.wmf, replace // i is just the number of the cultural sphere
}


ologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat

* -- bayes, dryrun -> gives parameter names, required for diagnostics //thinning(100)
bayes , saving($out\low_edu, replace) thinning(5) : /// 
meologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) 

bayesstats summary, clevel(95)
bayesstats summary, clevel(99)
bayesstats summary, clevel(99.9)


foreach var of varlist low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
	subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other  none{
	bayesgraph trace Men_better_busin_:`var'
	graph export $graph\Men_better_busin_`var'.wmf, replace 
}
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"
local len_x : word count $traces
di `len_x'
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"

forvalues i=1(1)`len_x'{
	local j: word `i' of `traces'
	bayesgraph trace Men_better_busin_:`j'
	graph export $graph\Men_better_busin_inter`i'.wmf, replace // i is just the number of the cultural sphere
}




ologit Men_better_lead_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat

* -- bayes, dryrun -> gives parameter names, required for diagnostics //thinning(100)
bayes , saving($out\Men_better_lead_, replace) thinning(5) : /// 
meologit Men_better_lead_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) 

bayesstats summary, clevel(95)
bayesstats summary, clevel(99)
bayesstats summary, clevel(99.9)


foreach var of varlist low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
	subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other  none{
	bayesgraph trace Men_better_lead_:`var'
	graph export $graph\MMen_better_lead_`var'.wmf, replace 
}
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"
local len_x : word count $traces
di `len_x'
local traces "1.female#c.ccpostmacro2 1.female#c.ccpostmacro3 1.female#c.ccpostmacro4 1.female#c.ccpostmacro5 1.female#c.ccpostmacro6 1.female#c.ccpostmacro7 1.female#c.ccpostmacro8"

forvalues i=1(1)`len_x'{
	local j: word `i' of `traces'
	bayesgraph trace Men_better_busin_:`j'
	graph export $graph\Men_better_lead_inter`i'.wmf, replace // i is just the number of the cultural sphere
}



*bayesstats summary

log close
* try to find the command for the bayesfactor for each coefficient. bayesstats summary _b[x1]?
*bayesgraph trace Men_better_busin_:1.female#c.ccpostmacro2 Men_better_busin_:1.female#c.ccpostmacro3 Men_better_busin_:1.female#c.ccpostmacro4 Men_better_busin_:1.female#c.ccpostmacro5 Men_better_busin_:1.female#c.ccpostmacro6 *Men_better_busin_:1.female#c.ccpostmacro7 Men_better_busin_:1.female#c.ccpostmacro8 Men_better_busin_:1.female#1.soc, byparm
*bayesgraph trace gdp2010 muslims christians rural city, byparm

* -------- think about generating log odds charts from interaction
* -------- assume a LCA probability of one 

sum ccpostmacro1 -ccpostmacro8

disp "baseline: men in '1. religious, low emanc., most. Muslim'"
disp 0

sum ccpostmacro2
disp "women in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim "
disp .280*1 -.750*r(max) -.102*1*r(max)
disp "men in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim' "
disp .280*0 -.750*r(max) -.102*0*r(max)

sum ccpostmacro3
disp "women in '3. religious, collec., illegit. State vs men in 'mostly Muslim "
disp .280*1 -.116*r(max) -.329*1*r(max)
disp "men in '3. religious, collec., illegit. State vs men in 'mostly Muslim' "
disp .280*0 -.116*r(max) -.329*0*r(max)

sum ccpostmacro4
disp "women in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
disp .280*1 -1.410*r(max) -.124*1*r(max)
disp "men in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
disp .280*0 -1.410*r(max) -.124*0*r(max)

sum ccpostmacro5
disp "women in '5. WEIRD European' vs men in 'mostly Muslim' "
disp .280*1 -.190*r(max) -.290*1*r(max)
disp "men in '5. WEIRD European' vs men in 'mostly Muslim' "
disp .280*0 -.190*r(max) -.290*0*r(max) 

sum ccpostmacro6
disp "women in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim "
disp .280*1 -.127*r(max) -.293*1*r(max)
disp "men in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim' "
disp .280*0 -.127*r(max) -.293*0*r(max)

sum ccpostmacro7
disp "women in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim "
disp .280*1 -.148*r(max) -.257*1*r(max)
disp "men in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim' "
disp .280*0 -.148*r(max) -.257*0*r(max)

sum ccpostmacro8
disp "women in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim "
disp .280*1 -.580*r(max) -.278*1*r(max)
disp "men in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim' "
disp .280*0 -.580*r(max) -.278*0*r(max)


* -----------------------------------------
* ------------------- variables here ------
* -----------------------------------------

* -----------------------------------------
* ------------------- low education  ------
* -----------------------------------------
*label drop wm rows
*drop C2_Asian_vs_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD C6_sec_liberal C7_religious_Afr C8_secular rows women_men C1_Muslim
capture drop C2_Asian_vs_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD C6_sec_liberal C7_religious_Afr C8_secular rows women_men C1_Muslim
capture label drop wm rows

gen rows = 1 if _n ==1
replace rows = 2 if _n==2

gen women_men = rows
tab  women_men  rows

lab def wm 1 "women" 2 "men"
lab val  women_men  wm
list rows women_men in 1/4, clean

sum ccpostmacro1
disp "women in 'religious, low emanc., most. Muslim' vs men in 'mostly Muslim "
gen C1_Muslim = .280*1  if rows == 1
lab var  C1_Muslim "1. religious, low emanc., most. Musli"
replace C1_Muslim = .280*0   if rows == 2
lab var C1_Muslim "1. religious, low emanc., most. Musli"

sum ccpostmacro2
disp "women in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim "
gen C2_Asian_vs_Muslim = .280*1 -.758*r(max) -.102*1*r(max) if rows == 1
lab var  C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"
replace C2_Asian_vs_Muslim = .280*0 -.758*r(max) -.102*0*r(max) if rows == 2
lab var C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"

sum ccpostmacro3
disp "women in '3. religious, collec., illegit. State vs men in 'mostly Muslim "
gen C3_religious =  .280*1 -.116*r(max) -.329*1*r(max) if rows == 1
lab var  C3_religious "3. religious, collec., illegit. State"
disp "men in '3. religious, collec., illegit. State vs men in 'mostly Muslim' "
replace C3_religious = .280*0 -.116*r(max) -.329*0*r(max) if rows == 2

sum ccpostmacro4
disp "women in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
gen C4_sl_WEIRD = .280*1 -1.410*r(max) -.124*1*r(max)  if rows == 1
lab var C4_sl_WEIRD  "4. slightly WEIRD, (East Asian/Baltic)"
disp "men in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
replace C4_sl_WEIRD =  .280*0 -1.410*r(max) -.124*0*r(max)  if rows == 2

sum ccpostmacro5
disp "women in '5. WEIRD European' vs men in 'mostly Muslim' "
gen C5_WEIRD = .280*1 -.190*r(max) -.290*1*r(max)  if rows == 1
lab var  C5_WEIRD "5. WEIRD European"
disp "men in '5. WEIRD European' vs men in 'mostly Muslim' "
replace C5_WEIRD =  .280*0 -.190*r(max) -.290*0*r(max)  if rows == 2

sum ccpostmacro6
disp "women in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim "
gen C6_sec_liberal =  .280*1 -.127*r(max) -.293*1*r(max) if rows == 1
lab var  C6_sec_liberal "6. secular-liberal, Anglo-Saxon/Catholic Voice"
disp "men in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim' "
replace C6_sec_liberal =  .280*0 -.127*r(max) -.293*0*r(max) if rows == 2

sum ccpostmacro7
disp "women in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim "
gen C7_religious_Afr =   .280*1 +.148*r(max) -.257*1*r(max) if rows == 1
lab var  C7_religious_Afr "7. religious, collec. America, Catholic and Africa"
disp "men in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim' "
replace C7_religious_Afr = .280*0 +.148*r(max) -.257*0*r(max) if rows == 2

sum ccpostmacro8
disp "women in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim "
gen C8_secular =  .280*1 -.580*r(max) -.278*1*r(max) if rows == 1
lab var  C8_secular  "8. secular, low emanc., former socialist, illegit. State"
disp "men in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim' "
replace C8_secular = .280*0 -.580*r(max) -.278*0*r(max)  if rows == 2

*ssc install palettes 
*ssc install colrspace
*colorpalette Set1, select(1/3 5)
*colorpalette Set1, select(1/3 5)
tab C8_secular women_men

* ---- effects of men not exactly the same as in table sind weighted with laten class probability < 1 !!bgcolor(white) graphregion(color(white)) fcolor(white)bargap(4)legend(cols(1) region(col(white)) ) 

graph bar C1_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD  C6_sec_liberal C7_religious_Afr C8_secular if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0) title("low education") ///
yvar(relabel(1 "1. religious, low emanc., most. Muslim" 2 "2. secular, low emanc., Asian former socialist" 3 "3. religious, collec., illegit. State" 4 "4. slightly WEIRD, (East Asian/Baltic)" 5 "5. WEIRD European" ///
 6 "6. secular-liberal, Anglo-Saxon/Catholic Voice" 7 "7. religious, collec. America, Catholic and Africa" 8 "8. secular, low emanc., former socialist, illegit. State")) /// 
legend(cols(1) region(col(white)) ) ylabel(-2(1)0.5, labsize(small)) ytick(-2(0.5)0.5)  yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand)) bar(4, color(midgreen))  bar(5, color(edkblue))  bar(6, color(lavender))  bar(7, color(ltblue))  bar(8, color(sienna)) name(edu, replace)
global graph "E:\projekte\a5\0_publications\articles\socialism_01_journal\graphs"

*graph export $graph\low_edu_logits.wmf,  as(wmf) replace  

* legend(off) 
* -----------------------------------------
* ---------University better boys   -------
* -----------------------------------------

capture drop C2_Asian_vs_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD C6_sec_liberal C7_religious_Afr C8_secular rows women_men C1_Muslim
capture label drop wm

gen rows = 1 if _n ==1
replace rows = 2 if _n==2

gen women_men = rows
tab  women_men  rows

lab def wm 1 "women" 2 "men"
lab val  women_men  wm
list rows women_men in 1/4, clean

sum ccpostmacro1
disp "women in 'religious, low emanc., most. Muslim' vs men in 'mostly Muslim "
gen C1_Muslim = -.565*1  if rows == 1
lab var  C1_Muslim "1. religious, low emanc., most. Musli"
replace C1_Muslim = -.565*0   if rows == 2
lab var C1_Muslim "1. religious, low emanc., most. Musli"

sum ccpostmacro2
disp "women in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim "
gen C2_Asian_vs_Muslim = -.565*1 -.217*r(max) +.264*1*r(max) if rows == 1
lab var  C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"
replace C2_Asian_vs_Muslim = -.565*0 -.217*r(max) +.264*0*r(max) if rows == 2
lab var C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"

sum ccpostmacro3
disp "women in '3. religious, collec., illegit. State vs men in 'mostly Muslim "
gen C3_religious =  -.565*1 +.313*r(max) +.249*1*r(max) if rows == 1
lab var  C3_religious "3. religious, collec., illegit. State"
disp "men in '3. religious, collec., illegit. State vs men in 'mostly Muslim' "
replace C3_religious = -.565*0 +.313*r(max) +.249*0*r(max) if rows == 2

sum ccpostmacro4
disp "women in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
gen C4_sl_WEIRD = -.565*1 -.138*r(max) +.252*1*r(max)  if rows == 1
lab var C4_sl_WEIRD  "4. slightly WEIRD, (East Asian/Baltic)"
disp "men in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
replace C4_sl_WEIRD =  -.565*0 -.138*r(max) +.252*0*r(max)  if rows == 2

sum ccpostmacro5
disp "women in '5. WEIRD European' vs men in 'mostly Muslim' "
gen C5_WEIRD = -.565*1 -.860*r(max) -.091*1*r(max)  if rows == 1
lab var  C5_WEIRD "5. WEIRD European"
disp "men in '5. WEIRD European' vs men in 'mostly Muslim' "
replace C5_WEIRD =  -.565*0 -.860*r(max) -.091*0*r(max)  if rows == 2

sum ccpostmacro6
disp "women in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim "
gen C6_sec_liberal =  -.565*1 -.314*r(max) +.133*1*r(max) if rows == 1
lab var  C6_sec_liberal "6. secular-liberal, Anglo-Saxon/Catholic Voice"
disp "men in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim' "
replace C6_sec_liberal =  -.565*0 -.314*r(max) +.133*0*r(max) if rows == 2

sum ccpostmacro7
disp "women in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim "
gen C7_religious_Afr =   -.565*1 -.197*r(max) +.285*1*r(max) if rows == 1
lab var  C7_religious_Afr "7. religious, collec. America, Catholic and Africa"
disp "men in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim' "
replace C7_religious_Afr = -.565*0 -.197*r(max) +.285*0*r(max) if rows == 2

sum ccpostmacro8
disp "women in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim "
gen C8_secular =  -.565*1 -.029*r(max) +.289*1*r(max) if rows == 1
lab var  C8_secular  "8. secular, low emanc., former socialist, illegit. State"
disp "men in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim' "
replace C8_secular = -.565*0 -.580*r(max) +.289*0*r(max)  if rows == 2

*ssc install palettes 
*ssc install colrspace
*colorpalette Set1, select(1/3 5)
*colorpalette Set1, select(1/3 5)
tab C8_secular women_men

* ---- effects of men not exactly the same as in table sind weighted with laten class probability < 1 !!bgcolor(white) graphregion(color(white)) fcolor(white)bargap(4)

graph bar C1_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD  C6_sec_liberal C7_religious_Afr C8_secular if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("university better for boys") ///
yvar(relabel(1 "1. religious, low emanc., most. Muslim" 2 "2. secular, low emanc., Asian former socialist" 3 "3. religious, collec., illegit. State" 4 "4. slightly WEIRD, (East Asian/Baltic)" 5 "5. WEIRD European" ///
 6 "6. secular-liberal, Anglo-Saxon/Catholic Voice" 7 "7. religious, collec. America, Catholic and Africa" 8 "8. secular, low emanc., former socialist, illegit. State")) /// 
legend(cols(1) region(col(white)) )  ylabel(-2(1)0.5, labsize(small)) ytick(-2(0.5)0.5)  yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand)) bar(4, color(midgreen))  bar(5, color(edkblue))  bar(6, color(lavender))  bar(7, color(ltblue))  bar(8, color(sienna)) name(uni, replace)
global graph "E:\projekte\a5\0_publications\articles\socialism_01_journal\graphs"
*graph export $graph\university_better_boys_logits.wmf,  as(wmf) replace  
*legend(off)

*############# here adjust values for graphs!!!!!!!!!!!!!!!!!!
*############# suppress legend except for last graph !!!
*############# legend(off) 

* -----------------------------------------
* ---------Men better business       ------
* -----------------------------------------

capture drop C2_Asian_vs_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD C6_sec_liberal C7_religious_Afr C8_secular rows women_men C1_Muslim
capture label drop wm

gen rows = 1 if _n ==1
replace rows = 2 if _n==2

gen women_men = rows
tab  women_men  rows

lab def wm 1 "women" 2 "men"
lab val  women_men  wm
list rows women_men in 1/4, clean

sum ccpostmacro1
disp "women in 'religious, low emanc., most. Muslim' vs men in 'mostly Muslim "
gen C1_Muslim = -.687*1  if rows == 1
lab var  C1_Muslim "1. religious, low emanc., most. Musli"
replace C1_Muslim = -.687*0   if rows == 2
lab var C1_Muslim "1. religious, low emanc., most. Musli"

sum ccpostmacro2
disp "women in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim "
gen C2_Asian_vs_Muslim = -.687*1 -.453*r(max) +.318*1*r(max) if rows == 1
lab var  C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"
replace C2_Asian_vs_Muslim =  -.687*0 -.453*r(max) +.318*0*r(max) if rows == 2
lab var C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"

sum ccpostmacro3
disp "women in '3. religious, collec., illegit. State vs men in 'mostly Muslim "
gen C3_religious =  -.687*1 -.302*r(max) +.010*1*r(max) if rows == 1
lab var  C3_religious "3. religious, collec., illegit. State"
disp "men in '3. religious, collec., illegit. State vs men in 'mostly Muslim' "
replace C3_religious = -.687*0 -.302*r(max) +.010*0*r(max) if rows == 2

sum ccpostmacro4
disp "women in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
gen C4_sl_WEIRD = -.687*1 -.396*r(max) +.281*1*r(max)  if rows == 1
lab var C4_sl_WEIRD  "4. slightly WEIRD, (East Asian/Baltic)"
disp "men in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
replace C4_sl_WEIRD =  -.687*0 -.396*r(max) +.281*0*r(max)  if rows == 2

sum ccpostmacro5
disp "women in '5. WEIRD European' vs men in 'mostly Muslim' "
gen C5_WEIRD = -.687*1 -1.308*r(max) -.189*1*r(max)  if rows == 1
lab var  C5_WEIRD "5. WEIRD European"
disp "men in '5. WEIRD European' vs men in 'mostly Muslim' "
replace C5_WEIRD =  -.687*0 -1.308*r(max) -.189*0*r(max) if rows == 2

sum ccpostmacro6
disp "women in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim "
gen C6_sec_liberal =  -.687*1 -1.102*r(max) +.029*1*r(max) if rows == 1
lab var  C6_sec_liberal "6. secular-liberal, Anglo-Saxon/Catholic Voice"
disp "men in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim' "
replace C6_sec_liberal =   -.687*0 -1.102*r(max) +.029*0*r(max) if rows == 2

sum ccpostmacro7
disp "women in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim "
gen C7_religious_Afr = -.687*1 -.972*1 +.084*1*r(max) if rows == 1
lab var  C7_religious_Afr "7. religious, collec. America, Catholic and Africa"
disp "men in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim' "
replace C7_religious_Afr = -.687*0  -.972*1 +.084*0*r(max)  if rows == 2

sum ccpostmacro8
disp "women in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim "
gen C8_secular =  -.687*1 -.515*r(max) +.013*1*r(max) if rows == 1
lab var  C8_secular  "8. secular, low emanc., former socialist, illegit. State"
disp "men in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim' "
replace C8_secular = -.687*1 -.515*r(max) +.013*1*r(max) if rows == 2

*ssc install palettes 
*ssc install colrspace
*colorpalette Set1, select(1/3 5)
*colorpalette Set1, select(1/3 5)
tab C8_secular women_men

* ---- effects of men not exactly the same as in table sind weighted with laten class probability < 1 !!bgcolor(white) graphregion(color(white)) fcolor(white)bargap(4)

graph bar C1_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD  C6_sec_liberal C7_religious_Afr C8_secular if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("men better business leaders") ///
yvar(relabel(1 "1. religious, low emanc., most. Muslim" 2 "2. secular, low emanc., Asian former socialist" 3 "3. religious, collec., illegit. State" 4 "4. slightly WEIRD, (East Asian/Baltic)" 5 "5. WEIRD European" ///
 6 "6. secular-liberal, Anglo-Saxon/Catholic Voice" 7 "7. religious, collec. America, Catholic and Africa" 8 "8. secular, low emanc., former socialist, illegit. State")) /// 
legend(cols(1) region(col(white)) )  ylabel(-2(1)0.5, labsize(small)) ytick(-2(0.5)0.5)  yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand)) bar(4, color(midgreen))  bar(5, color(edkblue))  bar(6, color(lavender))  bar(7, color(ltblue))  bar(8, color(sienna)) name(business, replace)
global graph "E:\projekte\a5\0_publications\articles\socialism_01_journal\graphs"
*graph export $graph\men_better_business_logits.wmf,  as(wmf) replace  

*legend(off) 

* -----------------------------------------
* ---------Men better leader         ------
* -----------------------------------------

capture drop C2_Asian_vs_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD C6_sec_liberal C7_religious_Afr C8_secular rows women_men C1_Muslim rows
capture label drop wm

gen rows = 1 if _n ==1
replace rows = 2 if _n==2

gen women_men = rows
tab  women_men  rows

lab def wm 1 "women" 2 "men"
lab val  women_men  wm
list rows women_men in 1/4, clean

sum ccpostmacro1
disp "women in 'religious, low emanc., most. Muslim' vs men in 'mostly Muslim "
gen C1_Muslim = -.526*1  if rows == 1
lab var  C1_Muslim "1. religious, low emanc., most. Musli"
replace C1_Muslim = -.526*0   if rows == 2
lab var C1_Muslim "1. religious, low emanc., most. Musli"

sum ccpostmacro2
disp "women in '2. secular, low emanc., Asian former socialist vs men in 'mostly Muslim "
gen C2_Asian_vs_Muslim = -.526*1 -.457*r(max) +.336*1*r(max) if rows == 1
lab var  C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"
replace C2_Asian_vs_Muslim = -.526*0 -.457*r(max) +.336*0*r(max) if rows == 2
lab var C2_Asian_vs_Muslim "2. secular, low emanc., Asian former socialist"

sum ccpostmacro3
disp "women in '3. religious, collec., illegit. State vs men in 'mostly Muslim "
gen C3_religious =  -.526*1 -.228*r(max) +.012*1*r(max) if rows == 1
lab var  C3_religious "3. religious, collec., illegit. State"
disp "men in '3. religious, collec., illegit. State vs men in 'mostly Muslim' "
replace C3_religious = -.526*0 -.228*r(max) +.012*0*r(max) if rows == 2

sum ccpostmacro4
disp "women in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
gen C4_sl_WEIRD = -.526*1 -.641*r(max) +.214*1*r(max)  if rows == 1
lab var C4_sl_WEIRD  "4. slightly WEIRD, (East Asian/Baltic)"
disp "men in '4. slightly WEIRD, (East Asian/Baltic)' vs men in 'mostly Muslim' "
replace C4_sl_WEIRD =  -.526*0 -.641*r(max) +.214*0*r(max)   if rows == 2

sum ccpostmacro5
disp "women in '5. WEIRD European' vs men in 'mostly Muslim' "
gen C5_WEIRD = -.526*1 -1.943*r(max) -.087*1*r(max)  if rows == 1
lab var  C5_WEIRD "5. WEIRD European"
disp "men in '5. WEIRD European' vs men in 'mostly Muslim' "
replace C5_WEIRD =  -.526*0 -1.943*r(max) -.087*0*r(max)   if rows == 2

sum ccpostmacro6
disp "women in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim "
gen C6_sec_liberal = -.526*1 -1.314*r(max) +0.012*1*r(max) if rows == 1
lab var  C6_sec_liberal "6. secular-liberal, Anglo-Saxon/Catholic Voice"
disp "men in '6. secular-liberal, Anglo-Saxon/Catholic Voice vs men in 'mostly Muslim' "
replace C6_sec_liberal =  -.526*0 -1.314*r(max) +0.012*0*r(max) if rows == 2

sum ccpostmacro7
disp "women in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim "
gen C7_religious_Afr = -.526*1 -1.097*r(max) +.030*1*r(max) if rows == 1
lab var  C7_religious_Afr "7. religious, collec. America, Catholic and Africa"
disp "men in '7. religious, collec. America, Catholic and Africa vs men in 'mostly Muslim' "
replace C7_religious_Afr = -.526*0 -1.097*r(max) +.030*0*r(max)  if rows == 2

sum ccpostmacro8
disp "women in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim "
gen C8_secular =  -.526*1 -.370*r(max) -.008*1*r(max) if rows == 1
lab var  C8_secular  "8. secular, low emanc., former socialist, illegit. State"
disp "men in '8. secular, low emanc., former socialist, illegit. State vs men in 'mostly Muslim' "
replace C8_secular = -.526*0 -.370*r(max) -.008*0*r(max)  if rows == 2

*ssc install palettes 
*ssc install colrspace
*colorpalette Set1, select(1/3 5)
*colorpalette Set1, select(1/3 5)
tab C8_secular women_men

* ---- effects of men not exactly the same as in table sind weighted with laten class probability < 1 !!bgcolor(white) graphregion(color(white)) fcolor(white)bargap(4)

graph bar C1_Muslim C2_Asian_vs_Muslim C3_religious C4_sl_WEIRD C5_WEIRD  C6_sec_liberal C7_religious_Afr C8_secular if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("men better political leaders") ///
yvar(relabel(1 "1. religious, low emanc., most. Muslim" 2 "2. secular, low emanc., Asian former socialist" 3 "3. religious, collec., illegit. State" 4 "4. slightly WEIRD, (East Asian/Baltic)" 5 "5. WEIRD European" ///
 6 "6. secular-liberal, Anglo-Saxon/Catholic Voice" 7 "7. religious, collec. America, Catholic and Africa" 8 "8. secular, low emanc., former socialist, illegit. State")) /// 
legend(cols(1) region(col(white)) )  ylabel(-2(1)0.5, labsize(small)) ytick(-2(0.5)0.5) yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand)) bar(4, color(midgreen))  bar(5, color(edkblue))  bar(6, color(lavender))  bar(7, color(ltblue))  bar(8, color(sienna)) name(leader, replace)
global graph "E:\projekte\a5\0_publications\articles\socialism_01_journal\graphs"
*graph export $graph\men_better_lead_logits.wmf,  as(wmf) replace  
 * legend(off)

grc1leg2 edu uni business leader
graph export $graph\combined_logits.wmf,  as(wmf) replace  

* -----------------
* -----------------
* -----------------
* ---- socialism --
* -----------------
* -----------------
* -----------------

list rows women_men in 1/4, clean

* ------------------------
* --------- education ----
* ------------------------
capture drop soc0 soc1

gen 	soc1 =  .280*1 -.487*1 + .047*1 if rows == 1 // women
gen 	soc0 =  .280*1 -.487*0 + .047*0 if rows == 1
replace soc1 =  .280*0 -.487*1 + .047*0   if rows == 2 // men
replace soc0 =  .280*0 -.487*0 + .047*0   if rows == 2

graph bar soc0 soc1 if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("low education") ///
yvar(relabel(1 "no socalism" 2 "socalism")) /// 
legend(cols(2) region(col(white)) )   ylabel(-.7(0.25)0.5, labsize(small)) ytick(-.7(0.1)0.5)  yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand))  name(edu_soc, replace)

tab soc1 women_men
tab soc0 women_men
* -------------------------------
* --------- university boys  ----
* -------------------------------
capture drop soc0 soc1

gen 	soc1 =  -.565*1 -.030*1 + .039*1 if rows == 1 // women
gen 	soc0 =  -.565*1 -.030*0 + .039*0 if rows == 1
replace soc1 =  -.565*0 -.030*1 + .039*0   if rows == 2 // men
replace soc0 =  -.565*0 -.030*0 + .039*0   if rows == 2


graph bar soc0 soc1 if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("university better for boys") ///
yvar(relabel(1 "no socalism" 2 "socalism")) /// 
legend(cols(2) region(col(white)) )   ylabel(-.7(0.25)0.5, labsize(small)) ytick(-.7(0.1)0.5)   yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand))  name(uni_soc, replace)


* -------------------------------
* --------- men business    ----
* -------------------------------
capture drop soc0 soc1

gen 	soc1 =  -.687*1 +.311*1 - .006*1 if rows == 1 // women
gen 	soc0 =  -.687*1 +.311*0 - .006*0 if rows == 1
replace soc1 =  -.687*0 +.311*1 - .006*0   if rows == 2 // men
replace soc0 =  -.687*0 +.311*0 - .006*0   if rows == 2


graph bar soc0 soc1 if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("men better business leaders") ///
yvar(relabel(1 "no socalism" 2 "socalism")) /// 
legend(cols(2) region(col(white)) )  ylabel(-.7(0.25)0.5, labsize(small)) ytick(-.7(0.1)0.5)    yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand))  name(business_soc, replace)


* -------------------------------
* --------- men leader    ----
* -------------------------------
capture drop soc0 soc1

gen 	soc1 =  -.526*1 +.254*1 - .027*1 if rows == 1 // women
gen 	soc0 =  -.526*1 +.254*0 - .027*0 if rows == 1
replace soc1 =  -.526*0 +.254*1 - .027*0   if rows == 2 // men
replace soc0 =  -.526*0 +.254*0 - .027*0   if rows == 2


graph bar soc0 soc1 if _n <= 2,  over(women_men) yla(-1.2/0, notick) asyvars bargap(0)  title("men better political leaders") ///
yvar(relabel(1 "no socalism" 2 "socalism")) /// 
legend(cols(2) region(col(white)) ) ylabel(-.7(0.25)0.5, labsize(small)) ytick(-.7(0.1)0.5) yline(0, lcolor(grey) lwidth(medium) )  plotregion(lcolor(white))  ylabel(, nogrid) ///
bar(1, color(erose))  bar(2, color(ebblue))  bar(3, color(sand))  name(leader_soc, replace)


grc1leg2 edu_soc uni_soc business_soc leader_soc
graph export $graph\combined_soc_logits.wmf,  as(wmf) replace  


















* -----------------------------------
* -----------------------------------
* ---- MCMC estimation --------------
* -----------------------------------
* -----------------------------------



bayes: meologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other  none  ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians   ///
rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind)
est sto Men_better_busin_bayes

bysort _ISO3C_: tab none
tab none
tab _ISO3C_ if none > 0
 
* ---------------------------------------------------------------
* ---------------------------------------------------------------
* --- other items for further analyses --------------------------
* ---------------------------------------------------------------
* ---------------------------------------------------------------


ologit Men_better_lead_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat
meologit Men_better_lead_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if  e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto men_better_lead



ologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city
fitstat

est sto test1
esttab test1 using $out\test1.rtf,  b(%5.3f) alignment(l) onecell ar2 nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist") ///
coeflabels( 0.female "male gender"  2.female "female gender" ccpostmacro1 "1. religious, low emanc., most. Musl." ccpostmacro2  "2. secular, low emanc., Asian f. socialist" ccpostmacro3 ///
 "3. religious, collec., illegit. State" ccpostmacro4  "4. slightly WEIRD (East Asian/Baltic)" ccpostmacro5  "5. WEIRD European" ccpostmacro6  "6. secular-liberal, Anglo-Saxon/Catholic Voice" /// 
 ccpostmacro7  "7. religious, collec. America, Catholic and Africa" ccpostmacro8  "8. secular, low emanc., f. socialist, illegit. State" ///
 i.female##ccpostmacro1 "female X 1. religious, low emanc., most. Musl." i.female##ccpostmacro2  "female X 2. secular, low emanc., Asian f. socialist" i.female##ccpostmacro3 ///
 "female X 3. religious, collec., illegit. State" i.female##ccpostmacro4  "female X 4. slightly WEIRD (East Asian/Baltic)" i.female##ccpostmacro5  "female X 5. WEIRD European" /// 
 i.female##ccpostmacro6  "female X 6. secular-liberal, Anglo-Saxon/Catholic Voice" /// 
 i.female##ccpostmacro7  "female X 7. religious, collec. America, Catholic and Africa" i.female##ccpostmacro8  "female X 8. secular, low emanc., f. socialist, illegit. State"  ) // labels der Interaktionen funktionieren nicht
 
 






 
 
 

reg soc_active age female ib7.education i.hincfel migrant_backgr educ_upward academic_parents i.reli_denom religiousness_c happy  i.cntry
est store m_soc
esttab test1 using $out\test1.rtf,  b(%5.3f) alignment(l)  coeflabels( 1.education "less than lower sec."  2.education "lower sec."  ///
3.education "lower tier upper sec." 4.education "upper tier upper sec." ///
 5.education "advanced vocational"  6.education "lower tertiary" 7b.education "higher tertiary" 1b.hincfel "comfortably" 2.hincfel "coping" 3.hincfel "difficult" 4.hincfel "very difficult" ///
 1b.reli_denom "catholic" 2.reli_denom "protestant" 3.reli_denom "other christ." 4.reli_denom "islam" 5.reli_denom "other" 6.reli_denom "none/refused" ///
 1b.cntry "Germany" 2.cntry "Great Britain" 3.cntry "Italy" 4.cntry "Poland" 5.cntry "Sweden" 6.cntry "Serbia" 7.cntry "France" 8.cntry "Slovenia") onecell nogaps not ar2 label replace 




meologit Men_better_busin_  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if  e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto Men_better_busin

melogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto mc
esttab mc using $out\cross_FULL_prob_2025_06_06.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")


capture log close
log using $out\ML_logit_soc_LCA_prob_2025_06_06.txt, text replace

logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 

* ---
logit low_edu  female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) 
fitstat

melogit low_edu  female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m1
* ---

* ---
logit low_edu   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) 
fitstat

melogit low_edu   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m2
* ---


* ---
logit low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) 
fitstat 

melogit low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m3
* ---

* ---
logit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) 
fitstat 

melogit low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m4
* ---

esttab m1 m2 m3 m4 using $out\cross_cl_prob_2025_03_06.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
log close





* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------





* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* -------          ologit university ---------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------

capture log close
log using $out\ML_ologit_university_soc_LCA_prob_2024_01_15.txt, text replace

meologit University_boy_girl_agree low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 


ologit University_boy_girl_agree low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 




* ---
ologit University_boy_girl_agree  low_edu  female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) 
fitstat

meologit University_boy_girl_agree low_edu female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m1
* ---

* ---
ologit University_boy_girl_agree  low_edu   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) 
fitstat

meologit University_boy_girl_agree low_edu  ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m2
* ---


* ---
ologit University_boy_girl_agree  low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) 
fitstat 

meologit University_boy_girl_agree low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m3
* ---

* ---
ologit University_boy_girl_agree  low_edu Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) 
fitstat 

meologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m4
* ---

esttab m1 m2 m3 m4 using $out\cross_cl_ologit_university_prob_2024_01_15.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
log close





* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* ------- ologit     housewife fulfilling ----------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------
* --------------------------------------------------------------------------


ologit housewife_fulfilling_rec  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 
fitstat
gen housewife_fulfilling_rec_ = housewife_fulfilling_rec
tab housewife_fulfilling_rec if e(sample)
recode housewife_fulfilling_rec (2.5=2 ) if  e(sample) , gen(housewife_fulfilling_r)


* ------------------------------
* ------------------------------
* ------------------------------
meologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  /// 
|| _ISO3C_:   female , cov(ind) diff  


meologit housewife_fulfilling_rec  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if  e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  




* ------------------------------
* ------------------------------
* ------------------------------

meologit housewife_fulfilling_r female low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc  ///
  gdp2010 muslims christians none rural city if  e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  



* ------------------------------
* ------------------------------
* ------------------------------

tab1  housewife_fulfilling_r University_boy_girl_agree

mixed housewife_fulfilling_r  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  /// 
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  

mixed University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  /// 
|| _ISO3C_:   female , cov(ind) diff  

* ------------------------------
* ------------------------------
* ------------------------------






capture log close
log using $out\ML_ologit_housewife_LCA_prob_2024_01_19.txt, text replace

meologit housewife_fulfilling_r  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none rural city  ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  



ologit housewife_fulfilling_r  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city 
fitstat

* ---
ologit housewife_fulfilling_r  low_edu  female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) 
fitstat

meologit housewife_fulfilling_r  low_edu  female ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m1
* ---

* ---
ologit housewife_fulfilling_r  low_edu   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) 
fitstat

meologit housewife_fulfilling_r  low_edu  ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc ///
    if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m2
* ---


* ---
ologit housewife_fulfilling_r  low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) 
fitstat 

meologit housewife_fulfilling_r  low_edu    ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m3
* ---

* ---
ologit housewife_fulfilling_r  low_edu   Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none soc ///
rural city  if e(sample) 
fitstat 

meologit housewife_fulfilling_r  low_edu  Age  Satis_financ_househ save_money chief_earner femaleXchief married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other   ///
i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc  ///
  gdp2010 muslims christians none  ///
rural city  if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
est sto m4
* ---

esttab m1 m2 m3 m4 using $out\cross_cl_ologit_housewife_prob_2024_01_19.rtf, onecell nogaps not label replace refcat(subj_class1 "lower class" christ "relig.: no religion" rural "area: urban" soc "former socialist")
log close








capture log close
log using $out\ML_ordinal_university_2023_11_27.txt, text replace

ologit University_boy_girl_agree low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 gdp2010 muslims christians none soc ///
rural city

meologit University_boy_girl_agree low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 gdp2010 muslims christians none soc ///
rural city if e(sample) ///
|| _ISO3C_:   female , cov(ind) diff  



ologit University_boy_girl_agree low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8 gdp2010 muslims christians none soc ///
rural city
tab year if e(sample)

foreach var of varlist cpostmacro1 cpostmacro2 cpostmacro3 cpostmacro4 cpostmacro5 cpostmacro6 cpostmacro7 cpostmacro8 {
	sum `var' if e(sample)
	gen `var'_c = `var' - r(mean) if e(sample)
	}
foreach var of varlist cpostmacro1 cpostmacro2 cpostmacro3 cpostmacro4 cpostmacro5 cpostmacro6 cpostmacro7 cpostmacro8 {
	kdensity `var' if e(sample)
	}
ologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural city
meologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural cityif e(sample) ///
|| _ISO3C_:   female , cov(ind) diff  

* --- without and with interaction
meologit University_boy_girl_agree low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
ccpostmacro2 ccpostmacro3 ccpostmacro4 ccpostmacro5 ccpostmacro6 ccpostmacro7 ccpostmacro8  gdp2010 muslims christians none soc ///
rural city if e(sample) ///
|| _ISO3C_:   female , cov(ind) diff  

meologit University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural city   if e(sample) ///
|| _ISO3C_:   female , cov(ind) diff 


* alternative specifications
*|| _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  
*|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff 

ologit  housewife_fulfilling_rec  low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural city  gdp2010 muslims christians none  ///



* --- does not work due to initial values
meologit  housewife_fulfilling_rec  low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural city gdp2010 muslims christians none  rural city if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  


kdens housewife_fulfilling_rec, bw(.7) // distribution ok

mixed  housewife_fulfilling_rec  low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
rural city gdp2010 muslims christians none   if e(sample) ///
|| _all: R.year || _ISO3C_:  ||  cnt_yr: female , cov(ind) diff  


meologit  housewife_fulfilling_rec  low_edu female Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 University_boy_girl_agree low_edu  Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
 i.female##c.ccpostmacro2 i.female##c.ccpostmacro3 i.female##c.ccpostmacro4 i.female##c.ccpostmacro5 i.female##c.ccpostmacro6 i.female##c.ccpostmacro7 i.female##c.ccpostmacro8 i.female##i.soc gdp2010 muslims christians none  ///
gdp2010 muslims christians none rural city if e(sample) ///
 || _ISO3C_: female   , cov(ind) diff 

log close




* -------------------------------------------------------------
* ------------- prediction of random effects: CONDITIONAL
* ------ u0 and u0se repeated for each FSW, only one per cnt
* -------------------------------------------------------------
*global graph "E:\projekte\a5\WVS\graphs"
*keep if e(sample)

logit low_edu Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
rural city

melogit low_edu Age  Satis_financ_househ save_money chief_earner married  ///
subj_class1 subj_class2 subj_class3 subj_class4 christ muslim other Men_job_women_bin   ///
i.female##i.predclassmacro  ///
rural city  if e(sample)  ///
 || cnt_yr:  fem_centr  , cov(uns)   

* cult_macro1Xfemale cult_macro2Xfemale cult_macro4Xfemale cult_macro5Xfemale cult_macro6Xfemale cult_macro7Xfemale cult_macro8Xfemale

sort _ISO3C_ year
capture drop randEff* randEffses* pickone

predict randEff* , reffects reses(randEffses*) // random intercept
descr randEff*
sum randEff*

egen pickone = tag(cnt_yr)
sort randEff1
generate randEff_rank = sum(pickone) 
serrbar randEff1 randEffses1  randEff_rank if pickone==1 , scale(1.96) yline(0) mvopts(mlabel(cnt_yr) )  ///
xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white))

serrbar randEff1 randEffses1  randEff_rank if pickone==1 & randEff_rank > 60, scale(1.96) yline(0) ///
 mvopts(mlabel(_ISO3C_) msize(large) mlabposition(12) mlabcolor(gray) mlabgap(10) mlabangle(45)) ///
 xtitle("rank of random effect") ytitle("empirical bayes random effect 'female'") plotregion(lcolor(white))
graph export $graph\serrbar_u1_female_COND_60_78.wmf,  as(wmf) replace 


predict gew_hat, fitted
sort randEff1 _ISO3C_ female
twoway line gew_hat female , connect(ascending)
graph export $graph\random_slope_u1__femaleCOND.wmf,  as(wmf) replace  	


save zwischen2.dta, replace

