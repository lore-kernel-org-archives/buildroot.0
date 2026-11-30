Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11E9606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 15:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nY+bMd55;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WhqNMoRA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEB0380CD9;
	Mon, 30 Nov 2026 15:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zUGruVojzUta; Mon, 30 Nov 2026 15:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DEA58809CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051299;
	b=DlI4GelsmhAy4oOmcYbk5+tiAZnoOdMSE+1kFtkKX3tbBt5vSLJrTxw5J9oVnA4xOSsx
	 hDJ17jzxYIQGCp3ANfTdrmCrAgGyWZ/iBTSSg1iKu4XGCVV4NSAQEsrZ2lzKoY5INtRfu
	 26cR63dwBRV6WdC+omatAlLAE9N7CX9J9dpWownkpF8Jsb6K+Ufj1UilwpyJ/I7KRRZrn
	 aT+OLKuqlEZpYJU9XGYJWGJCtJucuY55Nnw//Ueac1pK/JLxwW94dOBsePwNsnkE3SMWo
	 tOCkzdLC1P0nPWQmiL1zYA8ZiIUKtMd+Qt1ld7hzAe1yQQKETAdcjBi4RIianTbTPGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=p94kya7NPYTS3FAeVW+UbYd7jTNHuLqG7S7KXzN/cxg=;
	b=LGgf/V1SzJSF4RRW+/TEoHdFJdXfTAl5qEe5xljg7ZBot6ziedqTwtfTNXm1zpCTws+D
	 lKuXjrdUXCQZDFXpaxlqoKBb54iVjdnsYxEyd1K/r8jwqvFoPYrhYWQAZ7eQshfNb9Tzk
	 iL8RG/By9AJaJbqxsHws3y7OstqrTsU0r8mec2oi67V0w2mIrxHWKY5kaegbm5BRx7x/K
	 DLEOtvc43yhyFhtSP2LodGDKPMjrYQNvV6L7pB6amtGrp1jg+Vounei3tfWH5l50kSksP
	 cRoSwzWlh5dl4GkOpUAKTRNWYwa/7ozX7sTQHQTW8vRI6xDsVCuuqWcJh8HpOZWLyaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796051299;
	bh=p94kya7NPYTS3FAeVW+UbYd7jTNHuLqG7S7KXzN/cxg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nY+bMd55A/tRWSZh4NA3dQUU4ZLBHGiRtgpQwIP1PlPCIvJLMq0lTo3PuGnWTp1Se
	 LkjWzM0jeyMTcg84CEuo/rZoqXg35o/wlgqqzjn/n7GSo5Jg8rD9k0p5yQ0Ctum0NQ
	 PMF2g8dk4KSfMLr6uXwzfaBw5yyueWL9JnWZO91esHEYDUzro4ourVyKTbjwhmH95G
	 CiP7komrZ6J7diiE8o8SSRFnPTA20yZzdmq8i0KMzLg/bGr/yUw7py80D+Wyi0fvOj
	 7unavQNeXTI9tPaB19/QjXleIzL1KlE/a7dSiNjhHAX+yoyZGkI8N+3CAlgCpxbJLV
	 C6x9qtuLrA/ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DEA58809CA;
	Mon, 30 Nov 2026 15:08:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE4D23C0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C09E860755
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I8eNb2qC5fSE for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 15:08:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9781560708
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::1;
 helo=sy2pr01cu004.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=WhqNMoRA
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9781560708
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3adD8uMtypTsb/kinjwoycfYifMsK1v64emR9HtS1rQ=;
 b=WhqNMoRAt1cm4FfhHiZeu1Sgg9EW7fqDhEBwB7bfXUvr6DoOf8rmeFcc2qb/Mf+FfRERXJsTkp6NYQHlv3i7g3cj0EoWuKzfws07+25yGyZyYc0wZzop/Nr05ruZNDc6xAQOeozLA9aR4cktsGTpbqp1CeQTgVViNRlqNd1AiWTfJrm0BgVQ9zfV5yeDKOjeV+EFzR5rfmoiPg5bs+S84UbzFrpsSiEaeuiSlF07ZDxeOBOTKufbEKPmzwsQNrPz3cZ9ni6pUmzutkeLGXtKxCO3XD1gW/+Wtf8u0MA2MHCla6pYesVy3cMgZpSVAVBioNTnU/f+G1s7oOKp7z3gZw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0103.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:262::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 15:08:08 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:08:08 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261130095900.2656857-23-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095900.2656857-23-giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 23:07:48 +0800
Message-ID: <SY8P300MB0041C346F2A052D7FFE6C572B54E2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=428; i=tfx2001@outlook.com;
 h=from:subject:message-id; bh=bBv/Awwz/SRon6jG6MMfBfrwMW4/H/A4DI4uX1iP8pM=;
 b=owEBbQKS/ZANAwAKARwPraXT/AvaAcsmYgBrDZFNP7jXoQlhj6fDEC4sXoSJw+NCOGK+d6mIm
 pB2pY4t63OJAjMEAAEKAB0WIQTM77vWq2MBMkgGqAccD62l0/wL2gUCaw2RTQAKCRAcD62l0/wL
 2qYLD/9veFALxm8f9h7V8xQCTl0UXcZXXN2TYYE5ouHPR235iaI9VtRxuffZ4al4GpkoueMcWHN
 vP+XSHwkzQz1X66zwaicJI7sS1xtFG+aUN7v+5uBpc4UEEciitnpSK7zTHvLwcknhowmwMob7sN
 wQo3Rbyt285Wsq0izQ6Zl1/9IsBLaQIZhfwAx+dJFQenbdCfHFQjEzGqHN6vnvRMnOrQ08q7OG0
 HVx+51EjyoAAmHshwVV+CNUiRPcCLY8sNqZGrDq3gQVvF9uA5m6OKaaZIDhnK7Rj5FRDS5DrcnE
 WMD209sW7WYRmdNt1l+rZsnumQtBKaWOAiaM9Ql/ryywF7GjJeppUqueZ389Pi2XAwzYppYlFyt
 shKEhG1+yWiuO0ol6fIQoMLoEGS4B3DwNl9W2GlrgnEf/5XSVyxM5UffFBD6DP3qGaFCWWnhSOx
 eN2Lnv1dqYfjo1LNmGLgA4vwpp8EJdsEEOl+qq58aVsVh5L1O1vsHIBinU8vY4yRXnZ07rWI0/6
 Fnk2knrSTTGHVBLdKhP1WVU9i4LPqru2bXPSwimoWeRPIRyjjHSGxoXETIbvhRb4vkkFI9YNHcz
 3usVafn+PxTI+qwgCVOH7CVlGeKwehsFoDj/wosXa0tYXShnnGxNcFe4NTLT0EWuGNmFZdZ6ftu
 RXLkafsdQ1d6fAQ==
X-Developer-Key: i=tfx2001@outlook.com; a=openpgp;
 fpr=CC1554EDEAE6C2E309538CB2EEA89BD13554CA50
X-ClientProxiedBy: TP0P295CA0031.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::12) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179605126894.635335.9059675821973896784.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0103:EE_
X-MS-Office365-Filtering-Correlation-Id: 31e39c69-ac8b-4fb1-c328-08df4ef3bdc2
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|260925184616899003|15080799012|51005399006|12121999013|24021099003|24121999003|5072599009|6090799003|22091999003|25010399006|41001999006|23021999003|40105399003|26121999007|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?RTQ1aWliTEJvYmJ6c2RYVmlsOHpLcU5HMXRQSGQ1SXNzV2xZWC9HS0w4Sk1Z?=
 =?utf-8?B?WGYyZWpuQStvdUg4SHpmMkh3cDNFWXNoQUNYd3dCNk51N2NqQlRMaDNaQ2hE?=
 =?utf-8?B?ZnplUU05bmpuSndIS0pnS3UzVUJiL2kvRGxYekduY3R2akcrNm1Gb2FYRGdi?=
 =?utf-8?B?QVVRenhZd2daeGo5d2pabFRDWmVWODg5d3dGSjlUeTB1WU9USTJUUWg4UUZq?=
 =?utf-8?B?L2FWVVhmQWQ5dUxqNFM2WWNicCsvS3VIVERWWnJ4YWFMUTRIa2U2dk1KWVph?=
 =?utf-8?B?L25GTU5ZYXlwaGVyclh1TzFFWDNyM3c1b0ZLZTdoVC9OTFI0eGRhczc1Y2Vu?=
 =?utf-8?B?OFF3NDM4bjRSSmIzNTFlaWNFRUxzbkFoeHNqaE9QbXhwdUNGNTFYK0xnN2Qr?=
 =?utf-8?B?WVd4SGUwMjNrWVR1TmtjN3BFOTd2eSt4Q3hoQ291b0VvZHdyVlY0bERnd1Fj?=
 =?utf-8?B?L2xhbmlsZFNpUFNhU1o4emlMWFlkdkQ1b1Ira0c0Wmd1VkxXOGNsS3J2WEZ1?=
 =?utf-8?B?L2c2bTJ1azdWWklXMCsxWjFTNzRLdktSS0l6d0gyd0kwVk1vT1lqRi9GSU9U?=
 =?utf-8?B?czUvWGg3NnZkclNQMWVZbkhTcmVrdmNpRTVzVjdEditjZnE0cDdVQm5GNkQx?=
 =?utf-8?B?bDB4eDNjaVNRNVlRaDRsWHMzZ3RPc2VuRjF3N3d2NTUvME80bWgyRG5tWURQ?=
 =?utf-8?B?engrdEg4bi9SRHNrRGRsb3l2ZmdpTWphMFU1ODhJT1hRT1U2NnBwVXRQQ09n?=
 =?utf-8?B?WXpOMktWcThRc2d0TlUwUVZVM0RqUzRCbTlHaVdvSmFoalhUWnRvTDJMT3pI?=
 =?utf-8?B?OHJ3U0tvYTZZR3QxSjA1ZVZib2NvRlNSZDZBaDgwYnljU2IrT3FQOTcyZzNS?=
 =?utf-8?B?VU9ZWndWeEJTVnQ5YlduR0xiUEFlN1p1dUdoUVNmQkFVT2p1SjN3QWlyTHV3?=
 =?utf-8?B?MHFUUmpMTUkxUi9UQ05KZlNsQTUzSzQ2bFR5MnhSUy9BSm9NMlBRcFJxKzRy?=
 =?utf-8?B?dDVQcDNwazU5QWNFWXNhNFlFTXBXSXkvaDdTb3BXclhqeVNwOEFneGNrV0hT?=
 =?utf-8?B?YjJ2YnBzRStZaWdzRDlldG1odThmOFJvV3dQTkdaOVUrb1daTmZUYnBVYXJw?=
 =?utf-8?B?aUZiYnlKNHlRUm1vUTgwTGg0VkRHeW04N2FYS1pBVGJRYzIvSlptSXE1L3F3?=
 =?utf-8?B?NDArcWhaOTdaV0FnVVpNSnNZWjhHcmM2Uk9HWlRkZW9VME1scFd1OW9qbmcr?=
 =?utf-8?B?QmlzbzdtWHExQ0E5eVpUZVhpQmhJTVJDOE9BZzROV2ZZNzhkUWV0RGd3QmxB?=
 =?utf-8?B?NEJPbVBkZGVvK0NpN1lGcnVaVWtpSVBBNm84YVRiZWFLUkE0MmNEc3NyWnU3?=
 =?utf-8?B?TENjbVV5OVVBOGI4cDRmdjIxQVVXSFd3YXJnU3F2cVYzRnJVMmIzVVdoV0F5?=
 =?utf-8?B?c05FK2FSbFU5eUxSejZEbVdSSVFOWS9oWTJCbUREUVErOGJLMHR1UUZRdHJn?=
 =?utf-8?Q?4VTnfw1BZeQkkfjzuL36bWRh4z3?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dTNCNHJnWE8vVGpvMkU0ZUx4NW0vRCttaUg1dmtaK2E3cENRc1Fldkt1VGZl?=
 =?utf-8?B?SW52b1IyOTZSdC9qY3lka3JZWWtFVWk0Ni9EY0gxOWVTa3E3S3R3RkhHazFL?=
 =?utf-8?B?cnlqeXQrMHJnNGNKclNOTFhtck5jYm9GNEN3TWZldWVWZGZUeFRsRGxCR0NZ?=
 =?utf-8?B?cHJpYVVLRlpET0pSZ0YwOWs1YW5NclJ3cE1rU2E0eTltQTl2RytHUHdRbHBZ?=
 =?utf-8?B?T3B1UEhObzUwakorWWxhRkJCK1pFZGNoN00zbDhnbE9KTG9BSnJhalRnNjJU?=
 =?utf-8?B?NkI1djFjaUY3Z1g1TFpxY2U2RFh1U2ZuRHRwelduTE1udXpzcmlmOWl6NDE2?=
 =?utf-8?B?YkFvWTJ3Rm5CbStvRjVzSm5ZNXBVeVlWVVBTbUtxcmJIYTNoVHZhTzRpUW03?=
 =?utf-8?B?U05lc3IvMzVTaUdLYzRJUHBkbnlpeWx6ME80c0UvbHczUUw3WWdlNVdzcnZK?=
 =?utf-8?B?Wk9hcHg2bVJwdFJlN2FsdElEeGp2TUNudkI5d0JWVnNkR1lQeHFHcDV6MWRU?=
 =?utf-8?B?cm8xK1NFcUZvbTNZOGxWdlJTTkcrZGVSZHlBczd2N1A1bWh0VnBDSEdvdGdD?=
 =?utf-8?B?NFUyK2hiYVlnbktGeXhpMGxxL09ROTFPbHlUNldHSFFnbXhwU3R4cC8zV0o5?=
 =?utf-8?B?QXc0djRpSUUvN216Z3ZqTStjWnJSdUh0MnhwQkI1TExOWGlPaUVzK3N2TzJQ?=
 =?utf-8?B?QkYxYnpsZUNYcGZDRjNEQzIxMnYwb0V2eThaWXpvRnR5cTZwR05aY3NIUlZq?=
 =?utf-8?B?Q0JSV05KeWZGb2VUQUNDcUxma2Y1T08vSTc0T1B6ZVhUYVhmY09ZVU5IMFRB?=
 =?utf-8?B?WTFYbzhZQ3NPZ0V1K1cvZnFrZ3N6SVNQVG5ZWVQzZXllZUpiKzY0NmhvRXpp?=
 =?utf-8?B?MDhtYTNYSnJjcVdWSGQ2WG1pNVplaC9INWZVVFM4QXN2VTZ3VHFpQUFEYkFC?=
 =?utf-8?B?T0gycXROL0hEZWhtVE0vUk1KZ1ZSbG9DYXZudFBpMXlmd2RJVEd5dlZuNG81?=
 =?utf-8?B?Z3lzRWF5VXhlYldWSjcrMm51SEpDS3ozT28zRERLQzV2cm5oY1lVeXVCSTRz?=
 =?utf-8?B?M3VQY3d4elQxeGRrY2pOT0E4bW93bDJlbXJiNjVSalpiaVJ0c2J1L2kxcUY2?=
 =?utf-8?B?QVpLTVJIRG44VUpxV3BWc0kwMktmTTU0NDlnNytmbXVCb25PZGZMdTNMVSsy?=
 =?utf-8?B?L3VMMnhlMnVTb1lJRVpnQjhqZjZCdjdrSWNDM1Q1aHQzZGZOZllGT1F0cXh0?=
 =?utf-8?B?d3ZhYkw1ZUplOVZ2Y1E5Szh3aG9pK1Z3S0xUbEt2UUNhZUVpMlVJM00wNW5V?=
 =?utf-8?B?MFNLV2wxV1NObXVCOGlqRHBpcjNndDVYT1h3WnArbThpRkwrTG5LcnBlYTF6?=
 =?utf-8?B?eWZoRlliNCtlakhwekdIdUJUaUIzMTZ0UXlxVGVsR0F2SDBDcVlrVGJvYzhn?=
 =?utf-8?B?dlFnTU1RRXN5eEpuZVQ5LzRyQmZXcGRGeHhQVGZaZW1hdzBWUG5vQXRNb0hF?=
 =?utf-8?B?aGZTanVsL09CMmlhSDc0Y2RCdzgvTzlTY0xHNXpaRlFaZU1RSGpFUjJWM2Rt?=
 =?utf-8?B?bVk5RVVoRkZNUUMxT3I4Tmc3cHlSOHB3N3ZZbG9wTExhMkVMQ3E0VE1OVlJ1?=
 =?utf-8?B?RHFvRWNiNkx6cXptTnlBUTN5VnBpTGNsNG1GNVZHaHlGVTgzVnN1VXFWNFFC?=
 =?utf-8?B?elJPRUVxa24rVE43a0xEdWYzbWV5Rk9ORzlBUnRvcU9LSFRNZ3BpQTY3M251?=
 =?utf-8?B?V0hwNkRKZWVVWHFpTjd5UlMrYXFSOStldmpNbjFrZUpMcVpqNFFrT2xFZTJ6?=
 =?utf-8?B?U0VtdXhKYjQxUENmYUlJOXhMTzJ3bmdhQThTazVWalRvaFE5Q1c5K3gyZHVT?=
 =?utf-8?Q?1sjEEHpn7OFJP?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31e39c69-ac8b-4fb1-c328-08df4ef3bdc2
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:08:07.9707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0103
Subject: Re: [Buildroot] [PATCH 42/46] board/sipeed/licheepi_nano: fix
 genimage.cfg coding style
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:58:56 +0100, Giulio Benetti <giulio.benetti@benettiengineering.com> wrote:
> Fix the check-package warnings:
> 
>  - add the missing empty lines after nodes
>  - put the closing curly bracket on its own line
>  - remove the empty line at end of file
> 
> The generated image is not modified.
> 
> [...]

Reviewed-by: Fengwei Tan <tfx2001@outlook.com>

-- 
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
