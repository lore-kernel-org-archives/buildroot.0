Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39916606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 06:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eW4raBVm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=c8Yd9Lh9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05A0B403EE;
	Tue, 29 Dec 2026 06:07:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ape9KIskkI-1; Tue, 29 Dec 2026 06:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E318E403F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798524455;
	b=l6X2oGHYECSMMwCScuRXbuLC3NQGjwqs+dxHHZsaXKD2CAyPVk7bH8pGlY3dRjqE7nWs
	 NNBYYXil749zNJ8WQvl7+bcURgnCI1EbTkhGDly/8N/g/gk7O/MNyXjllNiaGAC98ygbt
	 SzzJ0wy76L7zHWLEHj+k97v4naKQh8Nqd3g0YRbhicnazh4A8Y+C6GbLe66DfKFhuy7Ru
	 o4/yeadKrmFmnHLw1oepAIQPstvCl4hKzT5N+dW4n73GKZ0bpQFTZKeeurQs4fS6Cx++9
	 5mdBOBHmKNCsiimFqcmdFtveXP4XHJTDouYXULLL21yLWTvulzSydzNoKowLAOBUY7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798524455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2/xInFiJ00mxt/mmdAp12zbc4ci9AvJcPRYWcCoryQo=;
	b=cJlENB/srcc9l1MFksYjWKg9A1FOfZXKXQSEWzxMUTUxinpEY0PxpDFVeeEXkZNFCwfb
	 zkM3Kfo1uRrD/dOBNl9If/VnzPw+QeboqASUsAJsVXfYFWrorO1M4ffacbN/qPjEupr79
	 SJnDoR7SXgzA1o0lpoy+Y5mUG11zeEPFzA77Y04cUexJYi9bSd1KtekeWNx8A22xf6s15
	 zuZsjU97HAFsPTlZ7L9fEizgvT0cKlCxG7sWf4C3L+rgetZw7Ncz0B3tTenCIZ4H5ytrn
	 G6xdeyl418Kt/0q4HimIOI+3QymcvIdD8Nbe+CeO4A0uPtkzVUtfSWEicTv2P/lKTag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=c8Yd9Lh9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798524455;
	bh=2/xInFiJ00mxt/mmdAp12zbc4ci9AvJcPRYWcCoryQo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eW4raBVmqGM6zf1aVqK4SkkfExNDYZJgNRNDF1n9gtyxWcG4+FaMuBjc5Q6y3LHTl
	 QFYXBn/5Q1E46V2eWER2XfoIJtXJc332evBzsrz9vOXQLSw5LWYq0LPl6fgbEA7keU
	 zX8w7a/h0wqiddOenh1TJzHTsfcAS8xHlTLK0Kb8su/Q+mhpeonBan7BqFoW7kS+6U
	 5kEK80gwev8yhQF/HV0Ybd7HHzAVwjTG3gWcU8udWJ97jI5gofprYGlEGJM2Nc6S0i
	 CKNjVtt9p45FTsqlnyIqOkHbCsNk6sFTywESqepdPZNQZekOdEAat3272sDBCgLcvr
	 vg77sNrC2Q+2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E318E403F1;
	Tue, 29 Dec 2026 06:07:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C8344D32
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:07:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5C6D403F1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7MHPpT64S79o for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 06:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 92E0C403EE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40d::;
 helo=sy8pr01cu002.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=c8Yd9Lh9
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 92E0C403EE
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6a4728dJzuuouI/Z+hBwFXw9/iUB0qou8XbKcCh/4w=;
 b=c8Yd9Lh907us+QIoxhFmTkRwjHy+T5k8vmeqjMRli3aUyXcA7aHiQkdvVD0uQdy/tOmpMZcoaJIxhHOwD0QVyB4wEHe1srn92xZB70SPaJ4JR0QwQzuSp1TaKPKi6+XrJPBX1afLCh6INzV0geTcN/pPQnstvQzdsmRaiU6HkvbYbS/p/qhSHcsgzM1GH70ig3NcQebFo3fi77KJyBPNqoIH6m8cMrc0SOLwd8yqkgi2vfm2P4xejdpWmv48qjjKQkf11fqgYorkLrHrw/FZMwKC7jf9Bk7oLz8ANgJXOR7LrUi+Azxftt4t+OxUjJCIf7skv8djnv34oVIVLrX6lw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY7P300MB1306.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:2c3::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 06:07:23 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 06:07:23 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Xukai Wang <kingxukai@zohomail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
In-Reply-To: <20261228164813.137644-1-kingxukai@zohomail.com>
References: <20261228163833.137317-1-kingxukai@zohomail.com>
 <20261228164813.137644-1-kingxukai@zohomail.com>
Date: Tue, 29 Dec 2026 14:07:07 +0800
Message-ID: <SY8P300MB004130920EEFF4C201CC2670B521A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TPYP295CA0023.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::7)
 To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179852442755.17712.7424228088130608940.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY7P300MB1306:EE_
X-MS-Office365-Filtering-Correlation-Id: 15a5e081-4760-434f-80ae-08df657200ef
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|21061999006|41001999006|24021099003|23021999003|25010399006|4140399003|260925184616899003|15080799012|24121999003|19110799012|6090799003|22091999003|5072599009|261223233016899003|1602099012|52005399003|40105399003|26121999007|3412199025|26104999009|440099028|10035399007|4302099013;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?cnVpYVdMNUF6UW9raTludDk5b3o1Vmk5UVVSa1pBeXB0ekZILzVHWHRtaUpL?=
 =?utf-8?B?OEZuRjNpUFdMMEp1Z0RoRDRVSktZVCtDMlhreEk1RENqcTUwcmFGbE5PWXJR?=
 =?utf-8?B?ZUdxRkpkemVvbzNxMzBVbXg4eTNONGxQUlIxY1QzT09vQWtzS1RIQU0wSFZh?=
 =?utf-8?B?OTdhTHg1bWdoYmxFR2t3YVRNN3BwUGRxQXQrU3V3VHhmakVvN1RITGZMd0pj?=
 =?utf-8?B?Q1NSNmpsN2VtYmpqOHFGQnU5ZmRQT3RybHZSUUpNUzM4Sk83V0psVklkcU8y?=
 =?utf-8?B?SzNnd3prOTJMTVJROEZDVDdlTGtVOEY0UnZCSHkwOGs0TGswRVhXOExEOUhO?=
 =?utf-8?B?cFFBTEQxUDBMblYzZjlJOFgyWUhtQ3JUQXNLQ3pSb2wxUVZFUkppN3dVN2pJ?=
 =?utf-8?B?aUE4UVZmcmxLeS9SMGlVUkVmdEI2S2I5ckEwNm81SXBjdnZIaVVVcjllWndG?=
 =?utf-8?B?N0psaEdNOUpWOVdqb0ZVSHRTdW1BdTdjakRHbmIzY3dMNGRITHdMcE45QTJM?=
 =?utf-8?B?d2Z3MzRhbkVlOVRUY1ZRYkJNWVV2d1p3Z2l3TDN4Zzg0bTZkczlITFdRcWJF?=
 =?utf-8?B?WnQvd3gyU3pRSGVHTHgwanZnaWxJbzVwRzVUZHYzL1p1eHJaajhSamNYcEhV?=
 =?utf-8?B?dHk0OUpFbEszb2ZjK3ByRUZCOWtSRk02RFh4TE5XbEhQaCt4dERkMjBRVVdu?=
 =?utf-8?B?S050a0lITGxheEt3ZUNrTjlVQU9tQlpaTm1oL1ordVRZZ1llb2k5eHVBWlNz?=
 =?utf-8?B?bmJQN1ArZERWbXFhZnpwQ3dOUEJnM0F1Q004eXlaeFU1b2x1YnZCWUVTQnhR?=
 =?utf-8?B?RklpWlErL0tIQkZSaXo2RThFQ2FiRjJUalVBTWY1TktVdmR4K2pEVUxmLzNh?=
 =?utf-8?B?dityejNJYWpGVlFHV01rb1k0MjNEWTB3STBJWXVsVkJZVXpwVGxyWGlLdFN4?=
 =?utf-8?B?YzlNUlVGNm9iRi9MMzBwNVB1VVRFcklkazdoK0JkWGkwanRmYk9KREtyS0E2?=
 =?utf-8?B?WTBqbXdER3FEN1Z2cmRXcVBCR3hXa3BtSnc4R3ZmNE9ZSDRaeWZvRllJcDZO?=
 =?utf-8?B?ZWhDalpKdjV0alhBQXZSOTR1NCttSEM5TityTUlMeERGcEdMZzJEcFBIbmVJ?=
 =?utf-8?B?Y2hEWUxyT05EKzdYa2VxUXRGSXJPL1NTQW9VM0RPTXVORUJqTHNkU3J4WFoz?=
 =?utf-8?B?U3NLREtvYkhRd3hQVEFRTzg2b0RYMGpBNFVONVlFOWNKWDl1QjZ6TDJWcDBU?=
 =?utf-8?B?VC9rQ01ZYXRoUkVSRDJQTHFEeGJ0UEs0MEJLbWVaR3psWFF3M0tjTVdEeWJM?=
 =?utf-8?B?UUg5NUxQdjA3K3ZWbmM3UHpIeXA2M3NjTU4zMThEUzdERlNGTG1QVnVTVDlW?=
 =?utf-8?B?M2pDOElQSkdYMnhOTkttTk9qekVPbmhpMnRQd2ZJdHBtc3F0Q3owanR6V2lX?=
 =?utf-8?B?T3dtMFVxWlJ0RnVSb1hHSkR4a1pDVjMxU2FZc3lyb3lVMjhQa3RSZzFBd29m?=
 =?utf-8?B?ZkFuT2RGSTVNbWFnTkpCRnNyZFdvL0dhSlBJODBzaUhVWXM4OXZXeVYzZm4z?=
 =?utf-8?Q?ECO8Z8C888+oD7vbZTyXcAHWs=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2JQdXRIUVFuazZMa1pPNEdOQjhYMi9VbXE0cHBKb1IxMzBlK3kzRGxTcjhl?=
 =?utf-8?B?cjZia0dmT002VzEySnJEY0F1eXlUU3FoRkZQU3dVZFJyL2lqbGpyaCtwMC9z?=
 =?utf-8?B?MmdWZkFKdkQ5Y0p2TG4vUzAvcnp3dDgyeUFRemJWWkZvbHFVQkNJMkNYYVo3?=
 =?utf-8?B?K0tyNStnQnpmYXkvSHEwcjUwNnJvbjBseGExY0V5cEtZT2J4V1hNUVRyWUdQ?=
 =?utf-8?B?WlljbTRyOXJnaER0OFQvMmhHMGNuZUtSTmdvOENuV1JWUjduRzJhTGhGVUlB?=
 =?utf-8?B?cVNLYThjQ3FKL3cxMHZVTGtWdE44bUxQTGRzYkNQU3JXbTh6U1M3OEY5SnZT?=
 =?utf-8?B?OTRaY1ozOUc1MzhWeVlYOGhlL21rVXRDMkRhdHRTbzdaTkNSeEpxRDBJMXNq?=
 =?utf-8?B?Vm11VUZBcWt4TXhIM1R0ZzdoaGs3NkptMUg1T05UL2ZRRjdXMnFXNmJ1ZE5O?=
 =?utf-8?B?dldyZjdQQllVY3ZVWUQweGRXalZmam13MVh4ck1vdFF3UkRWNTVSNENxM1Zy?=
 =?utf-8?B?TFlkR0NRdFgvOGV3d1NZMnZBQm0yNG95dkNVYjRiMGRtWHRjTEF5VDYyVm8r?=
 =?utf-8?B?QW82NXNJaDNtOXJwcVQvUVhNa2F1aUdWQnZXbzd0ZzFONkxOUTRpWUNicW56?=
 =?utf-8?B?WFFTSWxNbXg5RGkzK1lSMkZlWk9HbTBVZ3RSZVd5bFNHWkZUVFlyWVF6VVFE?=
 =?utf-8?B?M2t1cEtRYWNPc1lSVXM1Zk1vM0JZSDRuTGZyaCsxbC85RkVhclc2TDBtclR1?=
 =?utf-8?B?MUQ2aFhHdXBLelhLZG1EMnhTL2JYdnFFVHhxck5FTFdqQmljSjVHL01OaDVl?=
 =?utf-8?B?c290QSs0eWhTTURiWlgrUmx6Y1JBRTZJbjkzV0R6aU1YY0JVSjRpZk0zMVhn?=
 =?utf-8?B?M2JweDhOc3kzbHk2eTlxbE1wNGFnUXBtcWdsYXFRSk15OXZ3ajJDbWxIY2wy?=
 =?utf-8?B?djZ6VDdHODkwOHRRUWtQemNtNFVuelk0aTBWVGhjUmRoODhlb3I1MGkxdVFS?=
 =?utf-8?B?UTkwMmVGeGVFeVZ0ZG9SY2dLN05BaTlpR3R5KzhzbjFBVFJtbnNyRE04Ymdu?=
 =?utf-8?B?dW5FMDA5end4d0Jjd0hiaE1hNnlTUSt4NjQ0WlBpUUROWXR3cTE4UmFORFJO?=
 =?utf-8?B?Z0lWL3Y1aXZoK3FGWDNUVnRHR2JwbTJoTWh2aDlxUFczSlY0c3Z6ZnF2RU01?=
 =?utf-8?B?Yk43TGNYSWNHSGJzcFdBY3RuNzFaOEExcW14YkpBKzUwd0s0R2xKN2lwenpL?=
 =?utf-8?B?QWZxZWNDV1ZZVXIvYllzdmJDNXYzWnA5cVNiRVowYlNZQVZIN1drNmtiaHQv?=
 =?utf-8?B?WlZvWjdmcklmeEpsejhOUDFya0lXOEJQOFk4dTNpZERTeTRnaWt2RWxpekRl?=
 =?utf-8?B?cERORkEzdzlIeXFjcWlmemNpSTNCU2JRUUlEWmRzT3FJUkRJVXVObFJoVFNO?=
 =?utf-8?B?RHZMdFJ1QjlxWVlDZWEyMU8vSSs4akFYMGNLY3lpeDRsNnRVR3U3OC8zU3Rv?=
 =?utf-8?B?UnJpVTNnakpYWERjb0xBeS9leHRRLzFFYll5L1hSa2gwN3ptZEVPWm45bUlD?=
 =?utf-8?B?WHc0UmRXODVnUHR4emY4OVVzR0RCZEp5cmRseVZSMVFtVTRtbXp5S2RtcmlE?=
 =?utf-8?B?NDBtT2RjTUZ1Y1pidWpaV2l1WmlNSENFeS83bHl4KzVoMFBGQXRZSy9naEo3?=
 =?utf-8?B?bjZIUEZ3ZmZWZ0plckthaXdMVEJYRjJRWVpWbGdPcTVySWd1M0RQdlQ1blAw?=
 =?utf-8?B?OHQ1dHlvdVc4SVVtblYzS1IxektyL3R5NFBCaGZhbnBOdk5IYnlETXcvb01u?=
 =?utf-8?Q?UcjnxmeLbOcydt0hf3KYie5EbeEYCoKQrfqOg=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15a5e081-4760-434f-80ae-08df657200ef
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:07:22.9283 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P300MB1306
Subject: Re: [Buildroot] [PATCH v2] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xukai,

On 2026-12-29 00:48 +0800, Xukai Wang via buildroot wrote:
> Since commit 13b242fdaf77, host-python-setuptools no longer depends
> on host-python-wheel.
>
> However, python-farama-notifications explicitly lists wheel as a
> build requirement in its pyproject.toml, causing the build to fail
> when host-python-wheel is not available.

It would be nice to reference the line in pyproject.toml in the commit
message:
https://github.com/Farama-Foundation/Farama-Notifications/blob/501c65764d2f412a65669516edef6c1a11dd64c9/pyproject.toml#L4

>
> Add an explicit dependency on host-python-wheel to fix the build
> failure.
>
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705

Please include the one line summary:
Fixes: 13b242fdaf77 ("package/python-setuptools: remove obsolete wheel dependency")

> Fixes: https://autobuild.buildroot.org/results/536053795e3187b3f28d8872f01bc3e4ca0dc367
> Fixes: https://autobuild.buildroot.org/results/926fc89baecd456158a3d28560d263d980c51d3a
> Fixes: https://autobuild.buildroot.org/results/6cef7c994b369c19b87e09c3e5c21ec211e66761
>
> Changes v1 -> v2:
>   - Remove the unrelated python-gymnasium patch accidentally
>       included in v1.

The changelog should not be included in the commit message. Please move
it below the '---' line.

>
> Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
> ---
>  .../python-farama-notifications/python-farama-notifications.mk   | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/package/python-farama-notifications/python-farama-notifications.mk b/package/python-farama-notifications/python-farama-notifications.mk
> index 14759d3b1d..691f124e91 100644
> --- a/package/python-farama-notifications/python-farama-notifications.mk
> +++ b/package/python-farama-notifications/python-farama-notifications.mk
> @@ -10,5 +10,6 @@ PYTHON_FARAMA_NOTIFICATIONS_SITE = https://files.pythonhosted.org/packages/ec/91
>  PYTHON_FARAMA_NOTIFICATIONS_SETUP_TYPE = setuptools
>  PYTHON_FARAMA_NOTIFICATIONS_LICENSE = MIT
>  PYTHON_FARAMA_NOTIFICATIONS_LICENSE_FILES = LICENSE
> +PYTHON_FARAMA_NOTIFICATIONS_DEPENDENCIES = host-python-wheel
>
>  $(eval $(python-package))
> --
> 2.34.1

Thanks,
Fengwei Tan

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
