Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ADB606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VPaMSe2v;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JfgTINHv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9929606E5;
	Thu, 24 Dec 2026 09:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZUeAHow4GBxH; Thu, 24 Dec 2026 09:31:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA7BE60B0E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104700;
	b=hloSyx6PLHsHYD9VK9G4Gx+i5UQkTHhUuzE4QRB30XVCIpSzOzWO2yYeEXdOLB/pyLIv
	 2Fv1oIMyXFcU+RbCtddz4+0yWKCYzTssrtL1Wc95/ZmjRwq1xpaQYLn5AgFiO6ejRCtNS
	 cGzwO2X6NslPDmNo1/IQ1WefmYZFa9UcllEhpR0+Hvb8v6FTobqQQATQsHatYnB7rAEqp
	 FYndg5GxE8J3DSC8+29aEpHtnJvOnYpmFXqHiDu7akDo8k/fAjc1fe0tlD+0xU/MBBcWD
	 CPmFmiDi8z3sSRjRlJvcirYNFaCL13xZ6TIHbd/Wjg8vjD/NMo6uyNhqQPP257X/IHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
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
	bh=oIEcnM18mEDOe1z1ze/OaxBKjAktIDj0qu32tVJZmCo=;
	b=s8c9XAcXQmjT08lZXa+mJ4ZwLs5lcTeWyzb8H/nFIArVePwQOMj4W1/DPnOUohz80wbo
	 SKwO0jfEcKPxB9Q0iAyFT0DQyhLGlAKn6IhQt7tCLTXYgRz2nGBYvjuFZ8zSiebyeUBAo
	 CIzhGbcSah1jKuNclQyG/vQkfBWq5pJhLLUNcTj1Y9CwWinR8F+iB77vFgtaywqH4y6eL
	 F1EuKK3kzWp5rnlJ2MXrhv7gSz8pSfRKHnoql6GlJWDV39DHNFcH34ugAtvDe+0Fa64nF
	 JDgSBrxt0dpDx3QMRN/BS0K8VbrsKGAQ4GHzx+92LxEo1o1ZJw/Yp99SVJ0v4ZB+h1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798104699;
	bh=oIEcnM18mEDOe1z1ze/OaxBKjAktIDj0qu32tVJZmCo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VPaMSe2v6zJuUk5BlFGATSw5FhptIxFB31iEpH06GM5Ga7yTuxPXgIQ7Fggt1U6lm
	 0k2aFY1dU7H+zo6SKJ+EWRV2CJAbHBHJZ32x5rNDGw+xB0Ef4jhmNAR4wK8fW6aWGd
	 B68k3EenkZ6RLIwicA15bY5jGtq4dxphWinukMrPCBohOT9WFPWPozooowROec9len
	 05S7+S7Kas0Xty53nEBFoDx3fpiuEpr6Qf8E7y+sAI9l7mrNJ+H5WgE4nMYtJ1urjL
	 L1xLJnc7cikIxkhthf5ccjmvasfDwUEHuD+T/TgwMB+RGb7dJNdzZzUP/nR+BRBbnH
	 XBLDzFmryfX/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA7BE60B0E;
	Thu, 24 Dec 2026 09:31:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 614F76C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:31:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 46C6340D32
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:31:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W2eQa4iB-5pl for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:31:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ED74840D16
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=JfgTINHv
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED74840D16
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ZPYTFhjY9APVZo4TkMM7TBfR7C8ylYPO2Zs21a3FYY=;
 b=JfgTINHvR6Df8t7qpm5/yo9OoevMHJJL8ywVSxlqamTy9CQKRIhEWWl87OJ/rZ6UEnRaW9JUqeOl+RZQNKoAHtAYmxVjhQujoBRB4Zt4mLab9KqYimzFF5Ofbu9Kt9cJWIcnzz7/CvsrVQd6mW8IDPwgwWTckJ1qE4TNCsPKTUZN9sKtmyCzkCzQsb/7KC08TxVZuAFQoc3FjcKy0fPJpyYgl9TcY8SJQ+31sqTfsbJpLThpCtu92B9aEtJ9Ma67AwcEmQEJ7CkrpOUzCx8L4gq7rsgnIexutiC57NoZUSUHa9w1J9z/MZVtlBW2Mt3IjP8nzsng2x3Z4dSuAHhXwQ==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 MEUP300MB0320.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:215::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Thu, 24 Dec 2026 09:31:27 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:31:27 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, eric.le.bihan.dev@free.fr, 
 fontaine.fabrice@gmail.com, guillaume.chaye@zeetim.com, ju.o@free.fr, 
 romain.naour@smile.fr, thomas.petazzoni@bootlin.com
In-Reply-To: <20260918225713.4013471-1-thomas@devoogdt.com>
References: <20260204141001.3962397-2-thomas@devoogdt.com>
 <20260918225713.4013471-1-thomas@devoogdt.com>
Date: Thu, 24 Dec 2026 17:31:13 +0800
Message-ID: <SY8P300MB00415D32420F95D1B826CBDFB526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TP0P295CA0027.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::14) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179810467330.19714.6267582694146122596.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|MEUP300MB0320:EE_
X-MS-Office365-Filtering-Correlation-Id: 87d27034-f584-43f9-86a6-08df61a0aef7
X-MS-Exchange-SLBlob-MailProps: =?utf-8?B?a1kwRTQrZUU4REQwZDRlb0JlVUxBS3VNenVtRkhLUFIyU0tWTW1SaFN5b2Fv?=
 =?utf-8?B?ZXZrT1pFRHZERmEwUjlVQ3ovZ1o1TDM3Y2xDWGZROW12VXM4b2VBQmxFWWpa?=
 =?utf-8?B?QW5QUFhFTmJWcXZHc3lBVXlPTlFnQnV4d1RnT0RuWSt4NFBSTkVtcWsyelBR?=
 =?utf-8?B?SWdZc1JzS25kYnE3MHBGWlFTRjNCbmFWQkFJT05ZSmpvL0Vjb0xZUThJUDll?=
 =?utf-8?B?WGM3ODZZQ2NRV0xseDczY0VYb3d6bHQzYXBrTjdVdFRGL211NFVwTUI5TzNP?=
 =?utf-8?B?UnRWd2VycGhhS0JkZ09oU3ZwVUdtWDFtQXpLTGVHWFk5NUQvZWpZL2RsdkVm?=
 =?utf-8?B?eVBjOW1FNnVjdW5BTW1IcWpoRjc4bTBVZGxuektGYmJaN0daMDdGTGc3bDN3?=
 =?utf-8?B?S1RjUDF6S205OHI2cXhXZS8rNG1Ic3EyV3g2VytvRzVmM3JVQndBbW9MOTVE?=
 =?utf-8?B?cG8wS2drbnpBcHNlS0ozZTcrdmdBWWF6MkZ0bEpEUHdMNXNidjJxV3IxdTZh?=
 =?utf-8?B?SlVSSTNCS0NIb0dRU2Yzd2svTHJPVmVVQWhXWjA0SUNlajRnYjdoTVJEL1Nk?=
 =?utf-8?B?S1hXV21FSmM4K0I5UXV1Yy93eFdFT3dRR3BVbnMvZVN5VVY3UnZMOUd6T3lv?=
 =?utf-8?B?N3JKcVB4U2ZjdmpuN1g2bVZ2OW5KTDNXdy9TcHBSLytnMVNrcWNnR3c2clNx?=
 =?utf-8?B?ekFEQUp6QS9rVm9idmJFd2F4VkNhZm4rYWNOdTR2SlNkQVBndll4bkVuRCtL?=
 =?utf-8?B?SEhtcVZEUXM1a2xibEVlR0l0MWhFNlV4aFlndHo2VjloYVpEM3A4UFFOMnkw?=
 =?utf-8?B?UTFlWGN6WkxwN1hzZlBQRlhRVUFzNXRFampKVlNFTEo4Ym1HVWlnQ3hpdldU?=
 =?utf-8?B?ZEp5YVlOM0ZYNzF1RXg4ZWp0by9BcTVkd1pzWUR5TXl6dWpQT3MwV3gzaHov?=
 =?utf-8?B?c1JrNWtnajNpVzRrL3JxU0FObnc3c2ZYeEM1bHM2MlYxV2Z0YlBwekJFWDl0?=
 =?utf-8?B?ZE9vZktudjUyVHFqY2hXRE1weG5Ud3owa1ZpUmdmMWhmS3lEYjBFb2NxY0Ju?=
 =?utf-8?B?V0taRkxQUjlXT25HeWN0by9IWFlpaXpHd1FLMG1pb1dwcmJRODJ3dFRkN01H?=
 =?utf-8?B?ZjR5YnlsMko2NnJTWjQxS2ZsRG5VU0NVWnJ3dysxVld5UE1qZGVOb3ZTRnhR?=
 =?utf-8?B?UWU3ajBFWDJRdk02ZlFGcnVyYlpPUi9TNGpDSllVd3M0Qk9XbXdHcE1HT2dl?=
 =?utf-8?B?Y2lXdzY3UnI1V3ozKzlueWpvSXljY1cvY0lDSmZOOXk0REN3Y0NPV0lQbi9N?=
 =?utf-8?B?SXhGR1ZXdmoyaXhWMkV6V3ZsQkh6ZGRubnR4dHI5Y3pCYm1nQ0ZNOGhXMnVs?=
 =?utf-8?B?dE1VZTQrekszL1E9PQ==?=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|4140399003|8060799015|19110799012|16041099003|41001999006|260925184616899003|25010399006|5072599009|15080799012|6090799003|24021099003|23021999003|24121999003|22091999003|261223233016899003|1602099012|40105399003|53005399003|440099028|26121999007|10035399007|26104999009|4302099013|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Y3JGS3AwUXhqUjVhWFZBeWdKV1dJV2JTZEVzYXpXRlBsSWJVMGJWcm1aWUdO?=
 =?utf-8?B?NUdPNWRacEo0ZEJadHRzeXNoVjFyVEFlNUxSUEczTG5LdHMyT0lMdGg2QlF0?=
 =?utf-8?B?OGIyc1FHbDg3SjY1QVZrWHhQdjVTWGVJYndVZmlDNGxXWWRyV1Q1WWlybTN6?=
 =?utf-8?B?VkdNQk1wU1V6T1ZaU3BsUjcvVnBJZFllNGR0QkFGMWVpSXR6YXhqeVF3VFY4?=
 =?utf-8?B?dGRwS1gxSng2RWh0OTNrYTNaSHVwbll1UlBRejZBSEN2dGVkc0hza1hnMnpL?=
 =?utf-8?B?SU9zdkZVODEyNEpuS0s3VEVHRGcySzdzMzFmVlJlcTFLWUMvQjgzR1ZjTmc0?=
 =?utf-8?B?Mk41V2tWc2VuVE1CRFZxdE54aEg2WnpDZzNySGtCZFV3L0tnYU9POWFRVzIz?=
 =?utf-8?B?enFVYWJ5Nm5WbGZKa1lPNm1adU5uZVkxTndFSllRaWxHZCsvbmRFNDk5czh0?=
 =?utf-8?B?bFYzMkEyZ3ZFd2w4QlVYNGxnQlk0MUExVWUwZ1JVU3F4Qlo2RlVXT2dlTjls?=
 =?utf-8?B?WmRLbEM2VUZLb2ZjbHBmcHFiN05VYmsxY0ZCWVB4MUdkanpzSnFRZS9NWTRK?=
 =?utf-8?B?UTNqMmwyRy9DeDUwK1JqdjNKaVc1RXNQL1cvb2U2N0VmVHU4S0drK0dRaFBW?=
 =?utf-8?B?SVIyZG9VOWdlako2SHZKRkl0UFo3SU0xS2ZjZnJUSlNuUXdvSmV6Z1ZFcUdl?=
 =?utf-8?B?MDQvNkxuaFNUc0U4M1l0LzlDSURuVCtNUWZYWVJpOElIZTZsYXpCSUJnWFg3?=
 =?utf-8?B?ZGNzZXVyV2E0cklIeTd2dDN3bndySFduQ3k1dTRvTkNqNzU4dG14RkVZRjJr?=
 =?utf-8?B?cm5JS0k2WkpFRVBzSnNLMEJmRDdEbzJkdlpWSXRFRnJ1YlB5aXFFZzRXSVRa?=
 =?utf-8?B?cXMwRVQ1NHQ5dVBlY0NOWEhuZDdURVkxbUp6NXpSVWlvMGZqUHhlWUNYNksz?=
 =?utf-8?B?K2pGVHhCL1dvc1dGMTNoUnN4N3cyWUVvQ1E3Nm00TG9hcDBMcXBXUzlYa0NO?=
 =?utf-8?B?ZUgrdlpIRDdyYzVVL1k1Nkg2YjdEUUlLdlJIdWRYTnFnY09YYXFjL0RoRUtK?=
 =?utf-8?B?M3N4R1NFYUw4bXlmcEZIek5pUzJpSmZPLy84OG1MMm9GY1p0OFMyUHUrV2hO?=
 =?utf-8?B?aDhsSFF0WjdKSVNwTjhrUFFvUjMrdVpqaFREQ09TemJVL1dSVWZCWm0xdHJ5?=
 =?utf-8?B?bWt2MG94MVdMWCtJNjdsQ3dFQjQrMXpUOFZhZGNXdFVVSW1QeXJNZmorQ2d1?=
 =?utf-8?B?akhlTUhMdCs5OFNyVkVhbTZLbnVQZmM4QmxtN3NSQjVLdXo4b0hScTl2cjIx?=
 =?utf-8?B?T3hMeWlsVWJUWE1waDlmNlhZcVZmdTQ4cTRQYkZvUTJCYmUraDR5TzlDbU1n?=
 =?utf-8?B?SGZCTkpCSlAveWhjeW5HSkxzclVhOFJTc3RKUWNDQ1pNTXBqREpEek9ROXNp?=
 =?utf-8?B?VFpwMENnb1Z0QzVpaEFyWE8zcFcrVHFEM0piK2RlQ3JweTFhMm5nQUE3RVc1?=
 =?utf-8?B?eTZrbkVYNXJ0cUxWVzdoN2UveEh0ZE1xdWVpWmNVbTZOOUR0L2NrYmlxc203?=
 =?utf-8?Q?CT8hXSvF86U7abGhnBsV3UYBY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjBvUFRiUmZiY3FMZThGdUlHNVhidzlhT0cvVUtPYkx1b0h4Wmltb01FQmZN?=
 =?utf-8?B?ZUdLZGRpVWswamNBZ3JGSklVakR3N0tDelNieWNNcStvYUpoRmtWUkViNlNx?=
 =?utf-8?B?Ui9JVXVwK2dmZjI1cm01MTJ3V0d2am1sSTYza3M0NjRyRjZGODk0Zm5ZNER6?=
 =?utf-8?B?RDJ3Y0RRb3FQUFdZSlVsbkcyMnJZNDAydE0ra1NON2txVTBvY1hobTZzL3J4?=
 =?utf-8?B?enlRMHRxSytkdTVmYXdyYjJjeDNmcnhlSFVleXBpRGhYVTBYNzdKUmNvVExr?=
 =?utf-8?B?cjBoQVg5a0ozZTR1RVdOSytOTzVMejhGYnYrSGh1NDhPWDZEUkh0d2I3czln?=
 =?utf-8?B?TERpV1RBdTZRM0NvY1Avc3N2UFRURG1rM3A4UVVoenpvZG1zZ1VYS3RvWWxY?=
 =?utf-8?B?RDlqMVAxeDUxOUJpajBSTDFLT05NaHlwRS92d09PTG5aRXhCQXBYQWFZWU5M?=
 =?utf-8?B?SVZPMXRKc0srN1RROUNDbFRlbUpSTTRSV0JjaTV5SndJd0kreFc5ZGduQ3Ri?=
 =?utf-8?B?Mm9yOUVlMWxDOXBlRDQ0REJoRWhIQlg1Y09za21ORDF5VlIrbzNEMWN1Kzl4?=
 =?utf-8?B?OGttUDNDWjZxS3VDbzhmSVlKNEZmMWh5dTJrdEQwaUVYNnVBcGF3MGlCNG8z?=
 =?utf-8?B?WWVUMVJvajRHdlM4Ulg0a3FUekplTUhjMENyMzREbWM0UjNZazNLYkRLRytD?=
 =?utf-8?B?WTNYd1o3UmRLZ1Z2SjhVcjdBUm5KMVVEQ3MyMVdvZzVUbzU2aElZOWRNcDdZ?=
 =?utf-8?B?MEE3TEVVV1AzYy9NWVkrcWljM0s0bERHOGxpVnZhNlhCWVJxdThnU01NRGRQ?=
 =?utf-8?B?VHdwaWlyN2F0ZTNGYlB4RUhjVkpPYVRvczVTZGtmekE3VWxFQy9nVGZuTkoz?=
 =?utf-8?B?RjJJYUlMZGJ1VkRFRDRBNDZZckV0QTArcnRiR3RjVEZSMmJlSlRzMlhGbkJE?=
 =?utf-8?B?TW9aNWZGMGM3ZEtEelFpbVJJNjMxckJERDRwd2IxWXM4eVJqdnBZWVBPYzNU?=
 =?utf-8?B?WXhjY056SVgvOXpyMkJmYjQ0ZHRLaURkU1lka0wzWkg0cTN5YVpuZ3AycUdP?=
 =?utf-8?B?ZWZvUFVmZUw4dC82cmRMTWRXTEl5cjhhM3AyZkxBUTlkYjBtaUlEdjlNVkYv?=
 =?utf-8?B?eVcrNlE5aXVzVUZ5cU45YzViUmlEZTZwczNjbCtUSWNmVVAzcTVLeUNYWkdJ?=
 =?utf-8?B?ZzlNb0ZNYXBzSGoxcVZ3SGRFcEg1YXVHYjIwUloxdFBNUGd0U1hTa3dHTlpz?=
 =?utf-8?B?bXRvYk4vYkdHb00vR0EvOWdLUzRYZHlWUXpTZUtZZjNUOTFTZVpHWmUwR3NB?=
 =?utf-8?B?NklJeGREU1QyMWwxbXFDOW1rOHh4VFJGcjBLMjdLNVVvM3ozZmZabDlnVkRG?=
 =?utf-8?B?SHhwOHh5ZWplZXBrTE1LVUk1a0orZmYwVmlER2JrakZVWGhXV2ZzUitVQSs0?=
 =?utf-8?B?WElTMEtvQVNhRkdlUUdLMHlFa3ZCaURpZnp2SCtvY0ZWMDl4TzE0clVhQVZY?=
 =?utf-8?B?KzFNUVh2Rlp0VnYwbVRMR0NndmkrOFg0Z1l3Z0xTT29sRU1hamZxMC95TkxX?=
 =?utf-8?B?dUV3VDRrWWd3eU0ycVo4VGZwUDNnMkJhUVpZU2t5cTBjNE85YjhNdTVXZlNp?=
 =?utf-8?B?VWh5bXZNSENrQzFMNVA3djcxQjZRTmRuUVVWM2EvV1d3ME1ZanY3TEF6enVB?=
 =?utf-8?B?c3dpLzZsLzhSbkwrck8wdWhHSExCTjd0NzRDOHpoRFlYNVFOd3FQNnFPNUFv?=
 =?utf-8?B?WUdZOW1MRTk5cHRHcHV5RXRSQVAwU3ZTakErd1Zsb0NQdkxaVk5wYXMxaDY0?=
 =?utf-8?B?THhQejJibFVwRG9Wc0NGU1ZzbHFId2dOVmpzK3NtQWNnRFU3NTdMRUlJekNr?=
 =?utf-8?Q?E78aej8DiHaR5?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87d27034-f584-43f9-86a6-08df61a0aef7
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:31:26.9961 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEUP300MB0320
Subject: Re: [Buildroot] [PATCH v8 1/2] package/pkg-cargo: add support for
 prevendored Cargo.lock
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas, and all,

On 2026-09-19 00:57 +0200, Thomas Devoogdt wrote:
> Add support for using pre-vendored Cargo.lock files in Buildroot
> packages. This allows package maintainers to provide a Cargo.lock file
> directly in the package directory, which is useful when:
>
> - The upstream package doesn't provide a Cargo.lock file
> - Specific dependency versions need to be pinned
>
> The implementation automatically detects if a Cargo.lock file exists in
> the package directory (next to the .mk file) and uses it during the
> vendoring process. The download helper searches upwards from the
> manifest to find the top-most Cargo.toml and places the lockfile there.
>
> To handle updates to the Cargo.lock file without bumping the package
> version, a FOO_CARGO_LOCK_VERSION variable is introduced. This defaults
> to 1 and should be incremented (to 2, 3, etc.) each time the Cargo.lock
> is updated independently. When set to values greater than 1, it adds a
> "-lockN" suffix to the tarball name to force re-downloading. When the
> package version is bumped, this variable should be removed to reset to
> the default.
>
> This work is based on ideas from:
> - Yann E. Morin's cargo-unchained branch:
>   https://gitlab.com/ymorin/buildroot/-/tree/yem/cargo-unchained
> - Thomas Devoogdt's patch series:
>   https://patchwork.ozlabs.org/project/buildroot/patch/20251019064503.2583945-1-thomas@devoogdt.com/
>
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

I am also working on adding the cargo-c package to Buildroot, since
gst1-plugins-rs [1] depends on it.

There is another approach to integrating cargo-c without adding a
pre-vendored Cargo.lock file to the tree: use the .crate archive from
crates.io, which already contains a Cargo.lock file:
https://static.crates.io/crates/cargo-c/cargo-c-0.10.28+cargo-0.101.0.crate

Here is my working branch:
https://gitlab.com/tfx2001/buildroot/-/commits/package-cargo-c

However, there is still an issue: because CARGO_C_SOURCE is explicitly
set in the package Makefile, pkg_source_ext is bypassed, so
BR_FMT_VERSION_cargo (i.e. -cargo6) is not appended to the saved
filename. As a result, Buildroot will not re-download the tarball when
BR_FMT_VERSION_cargo is bumped.

I'd like to know which approach the Buildroot community prefers: adding
a pre-vendored Cargo.lock file to the tree, or using the .crate archive
from crates.io. If the .crate approach is preferred, I will continue
polishing my branch.

[1] https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs

Thanks,
Fengwei Tan

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
