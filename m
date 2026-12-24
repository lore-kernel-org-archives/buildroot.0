Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BD4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MSDbnmqC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KDVJa41K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D63FB409CE;
	Thu, 24 Dec 2026 17:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HIY8Kgm4redy; Thu, 24 Dec 2026 17:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CB9814074E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132534;
	b=cNwQjWy82WCizfj9EHhaC2N4SHPQvEqjqTH6a2iiW0bwWTHHQa0n2z2EOzehEKw9NbPQ
	 IfD8FJIXnCofWgVJZON067I5+nlW9OFDtX9za+DW1KJfujkRJpjfcYf6m5ruHzWVDlHxN
	 3aGFtthQMiXOyldIa2drVpWTGXe8xpkDgqbh4CeRFaT8t0NcE20FeFpbQ7H1q157lZPod
	 +OeJmsMXTLqTbxDBc35o/sNpfOphHRElrFMf2cLXvqVJj+HliEtmnOS/Kk/l3rcBdTbey
	 zf7dZpQemzvTbUta7d8jLiAc48cHhQbxjESvunr/ty659zu9cbuMx3Uddc5p1Ft7ydA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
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
	bh=713Jmi3LRBlV7nii7XDxocwQXoMyqm0j9c1RVUHJdV4=;
	b=YHloBtBBnGDzUIoTVmoZIPsPZRDh0FYH5OTXoT53b1Ghitt0nvxe9XBs8mLbEBCK1K0q
	 zlIRhWbz0mSJOlm/Utr9Oo0JWQIFsOWEipSQu57zTO2gPO4f2xWCkI4LnJ4vwfDvxkJWu
	 +VwRY4QoUuoE+/0+Qvf2XnxOkkRfCxUaZtcgBPmB+vErpN5NTovqOXjg0xtGODbgz+79M
	 JmJqaZcoeogJGmzR06zxKoEz38tu611EsQ7j7oGp+MiL/hwFdyxWi0CagCnWGex7mNvZe
	 rX2W9JA8FNhsGETO2cd0YvgUgSKEdsJnLOc3ae52en3rPOK7eFqcjlVTJzA1BQtMh+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132534;
	bh=713Jmi3LRBlV7nii7XDxocwQXoMyqm0j9c1RVUHJdV4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MSDbnmqCvqzd3fjXI+r3VN+1zoTaeAGy9ZR6Vt/UpXDSRw23D1gsexW78yT8beZ47
	 Kx0OJYIpnTLHcWsh77dpiEwwQFRvz0XqrEbuPCzsqaealebsZrz49n0Na725yX1t/s
	 9Quir1SYSFzbZQstS6dngb8LFVkfqO3jSmSqzDIaTAYhusUyJIsZqDsbEsQS/+O0Jj
	 Dx5B8PAiVia91oTPN9Bkc4CRc6zuzU4F4MZ8qmenAwkphH4xoDKH2a+kepiozndJx6
	 XT8+3rRSPPO3+AuK9GMpyYkaXFZ72RQzV4NqqPsDZa3rRBNlOsBuF7S2kkevXNHcJU
	 g87LnR6QAt5YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB9814074E;
	Thu, 24 Dec 2026 17:15:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7617BEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C651A80E51
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ERkkE7yykung for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A660D809CA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=KDVJa41K
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A660D809CA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4SAri6pUmlCRyEsEvLRf2uDhJHIl99WiYMN9wrdeL8Q=;
 b=KDVJa41K171rQ/zmNRAFhO37kf05dAaaoAcGMSlpw8vsKZsrtUlJtmbro7BUcPhd93fBYH2LngDY+NNLv+x9iT07DfTR7EVUghOA0V+gETsKJWW155GE8RKGDDMSYo6p7qWgfqfof8qqYhWJT4VsYsjhDeAhQXGvnP9MAMlnyT4UVcIPbw42SD/ue1DKX15Psh/psWUvwYSK2rxARO1OLgaSI3NqB8S7FZ2fRb8Yo4TsGTQ1LTqfJ+cfvPK0I37b+QF/dfl5wO5xwzqtvE+PVt6leXqWZgEYd7SDenhODDzRxMBRsNaaDUcq1vJkj0VHaTfc45mLN4M9ZkC/ARlrRA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:21 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:21 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:04 +0800
Message-ID: <SY8P300MB0041A2D563ADB8B92F3BCF6AB526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-7-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 462903e6-94c1-45d9-f6b7-08df61e17d54
X-MS-Exchange-SLBlob-MailProps: obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2tR8zmAh8nK/fmFb5ZJPn0Gk3GOZ1QxxqCc6XjUG9XELLSZCG9GUl6KKEUAp5oERFjyLAUjNw/xH5mTaEQrFJLrv/fOGYznloQCP06JG5EGABZQYPSeO9q+eeyWf/Cv2nCqSu8NBcS9qL2UEKvPrAI4Wprq1li2YYQ8B7QSzJwAK8HBNSLvbFRlP6BmAtKLoZ4f3AM1z20TVM2ytkzKJkQDW7C+UcTzoCYRRtU6wDo6ICOjezXbIRjtz0eMoNyL0X2A6jTzsy8ebYy2WeO5UwNPg3waOFPzWZxFK9tkD2LM2fiGSJl6yejxOHIin92wcmxxi+XifW0dYt6/OOCT6t7O9bT35VMPfdQhhUYgKI7ZbAM5rJhmIxEBp0UlMTJsWaeGY3tyJELv2L6339MCZLb3dC2BEdFYFytnr7Bjc+pTc4oFaj6WJVIUtadG1ge4z9EvdF9JU5sbwc7v2JxULd8eQEGhwNk2sVrDERY88snZcr4xAaOlOTx0KsO96XqBfbwCj7xX4w8rD/tlp78iOPJcRvGcJd9+1VK7n3T838kWb/lUhMPjW9MJo8umWmOBCAYGA5l7O0GMGRKcdMpRV5QH5IzEbf3JiZzHz4R4kDHmQXxfHZawHNlusBKcyy8IAukF+9Tn6ZfAJv+eHGt78GvOR71qn9l5pcFNkWrdxo5kVmNP8KY2vTEAqeIyW7A38HX/kAcf5+85BFSxL64X567W45LMqs7tU6v+RPV+T/oE2DWH669SwquecXoVeO+jDzOlWa1BuHcGFRqvskRB2iiuvY0JJxXoSD
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|21061999006|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?dW9NSEptYjFXZVFPMWhNZTdwemVPSzZyRW5FcGtjRHRLbXFJb0ttOVFRaFgv?=
 =?utf-8?B?RHRHRVNhQ2ptZi9lTHlyZlBuY24rVHVFNk9oU2Qvb1h0VVp2czlnVFpSSnRD?=
 =?utf-8?B?S3RVd0NlYnJUYUlMaUN4MWp5bkVGaXhMME4wRC9GWk4yYXZrRDYxdzYyNDln?=
 =?utf-8?B?eUJHSHE3RElISWYrOHlWaS9yNzNBNVE2THQwZ0dMaDg4WVc0YTBkYXRLZWdx?=
 =?utf-8?B?T2t5bFJubGFpVWRISkNrR0NwSU9HclBzWDdTbVlHdVlyeWg0T2VJVjRrbFZ5?=
 =?utf-8?B?Q21wMTNZSmkwZDRoZTFRMGU0OXZCc2dkd0tpcUpFUlQzOE1XelJGYm1tVFk5?=
 =?utf-8?B?a0k5MW85Y3YvRnI0ZS95S1pJdm1BSWZxZ012dVpQMEdBRXNnZWhiL2NWNTJj?=
 =?utf-8?B?cFlyaHB0RjFZcnkyOENDLzMrWHVhL3NQbzRXYTBsRnpmNHJMdE5rRGdIMWZ6?=
 =?utf-8?B?QS9SQWd0citmMHlWdGVaS2c5c3JVSExFRHBiZVAxcjF3MStxWkpBS0V3a0VP?=
 =?utf-8?B?dmcrUHVPKzBFRmJiLzF0M1JzOE1xeTVhMnIvZzMrRHdzTlJJZHVtQ1JvbDhv?=
 =?utf-8?B?ek1sTVVQcCtCd3k4RitxVDQxdEg5L3d0TUYvMnpGUU1CazVYQis5MEF4UVZw?=
 =?utf-8?B?MVFJM2pycEdodGg5d3F4L2tPWHkwY05ScGh4dTBZZ09HV2lDUGNZU0xOdzVv?=
 =?utf-8?B?TzNxNHNITWtXT3NBY3ovbVk0dzQ3cFpQa2o2b3NLWE5USGtId1NORU4zTGlq?=
 =?utf-8?B?dk5vMmpGWU1yTXc2SVpSYWVrbjVrVWY4elUrTTZYc0t0VnRTZnJoWWVuUlVC?=
 =?utf-8?B?RE5wRm51OTRKU25FS1lxWUoyWlBQT3Q0U2ZQUkxRdE1TUWoxU0Q3ZUs2Y05h?=
 =?utf-8?B?Z01SOWQvN2h5YjArSnpCb1NxalVzdXRjUzFNcnU0NHMvcEcrWVZma2hCUUM5?=
 =?utf-8?B?eEdWbGVWL2F3QnBLcHJvRVZoNnd0ZXQ3SllWdmw4bDVOdWt5b3VscG42RHlj?=
 =?utf-8?B?bnJxMGFXR0RucFRUblFRSGRzaWZZSDhwRVlKVFRkbk5CRVJFOVVtclBWNDFK?=
 =?utf-8?B?WXBVSm5WYmlmZzJ5R0JnYi9iUDZabWczNXBvZWtqRGw0VE0vdXVocC9OaEx1?=
 =?utf-8?B?MHhqNkZyUDlIbHlHMi9kek1odEZrQ3JwRXFjc3BWSnFKckFxMUxVdDJoNk5l?=
 =?utf-8?B?TG0rMXVBQXhnL0l0LytSWDZpcjlIVHlTQVI0ckpoNENxSllwODI3MmxOVVI3?=
 =?utf-8?B?dkZjTnA1ZEhVcHMrYlU4M3V5K1Q2WHBtcWFwQ3NFQ3NTUmNSTzVwUTVuKzlP?=
 =?utf-8?B?MmkwUFh3L01JZlgrbzR3dkRhdlJnTEdkT2w0TGZQRU5NMVJaOEJObkM3eGQx?=
 =?utf-8?B?azlYb0RLcFBhZWdpcUFBbUJYWmZNa2J1Qzcwb1pLTmJLdGxySGMvMTlwaG1O?=
 =?utf-8?B?bkd3MGtvUkNqR3lxK21jYklCckpqckxmR0h4OWdac3JET2ZsVUUyWHJtZXg4?=
 =?utf-8?B?QklmMk0wL2k1dUc5K1BQaFo2TlVtRG1iRDhZVzBDcFpiVkwwNUlqclJlZzMw?=
 =?utf-8?Q?PFFzb6IZrg9qWwmjMd9p19oR7R3/xUpYPBibqqfnKKWMVQ?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTYraU85cUpGcDNuKzNhMENuZW0wM1FVem9hcVIwQ1o5ZnlDMWZWM0NQYldl?=
 =?utf-8?B?bmtBU2l5RnR3WkV6QXB6V0xBd1FNanBzOHZIdCtQV0d0OHRlZjdtTHBxYWs2?=
 =?utf-8?B?bVNUQkN3TXJoU2Nia0FFY29ZUk9qdnZjbmFWWFlWZXdZNHlFR2xRNW1MMzc4?=
 =?utf-8?B?RmFqVmpHTUlYMVh6NWJIOGo1V0xWcXZpN0hRUXZvWlo5TmVYMk1JK2ZTZnNI?=
 =?utf-8?B?WUExNHpWaXV3VWxtSEwxak9tRDB5ZDJvTXNyVzhyMmFQVXR6Wk4reHJ2b1dW?=
 =?utf-8?B?cFpyQkRiOHhKVFRQMmVYeVYzWVAzODBFK3g1UDZ3dWk4MlFGUUhMOEg1TnIw?=
 =?utf-8?B?MHZQZ0JCY3o0SlNtalYzdTVkTC8zQWRnY2V6SGpxY1l1VVE0MzJCdHl0M01t?=
 =?utf-8?B?TDNBSVRmeittUWI4bHJlam05S21JY2ZhQmQ5V2UwTDlyZUtPLytXSHd1QitW?=
 =?utf-8?B?SzFxdC9MQ3J6YnlnQWxKdHJYdUlOcWsvVllxL216Q0NkWm9iWW9XOURHZmhF?=
 =?utf-8?B?MWt0Ym9xMTc0eWxmbVZNVDZwOVRLU01WQkl1NWsyZVlkUjEwS1RHVnFjZDF2?=
 =?utf-8?B?eThsSm5SbHNyYkJmc1hqTGxkT2srSE41WGYrVW5Hd2t0VjFmLyt1THQyanNx?=
 =?utf-8?B?ZE9vb3JTQVZqcVAvUEJ4RGdSSkN5Q29aRDFVSUlHT256U0VtQ0xWcENHS2ps?=
 =?utf-8?B?SEVDZG9PRlYzQ2hlcTNxdmtVUjhlYkc2a3pHd2t5U3VjMFkxeXFHM2xNMHNh?=
 =?utf-8?B?ckpXTTk4NXZ4YUcwMnFDOXVxcndSRDh6OHBJcG1QakVHdUdBcWlPVW0vMDIr?=
 =?utf-8?B?RC9weE1IaUF0L0tPd0VzZGc0NERFNTFwTHZOWElndlpvb2pycGZvL2pGbFl4?=
 =?utf-8?B?ZEFBZWJTRmtKZFdidExtbkRCdmhFNjNwM2Q1ODBvZHgvdXk0ejB2VEhqdkNB?=
 =?utf-8?B?Q3VzRUZHeW9KK0ZaM3V3bzJjTDNsQ3g4SlRqVVUxRXd5L0lBdERheXRaclAy?=
 =?utf-8?B?L1RMK25vd2lzaGVsdWErc1VLdmtzQVJ0ak1kVjlObHE0VlM0NThNWThsdGxI?=
 =?utf-8?B?MXZtQnRFby9oUzl1WWI5b1BuOWlZSmZpV2FiVG81eG5ma20vbGgrSWtRNDlF?=
 =?utf-8?B?WEkycGoycGJ4R3FSa21XY0ljMU1IdDgwZEpCY2JiT3lZaXhkM1VPdHlhMGRM?=
 =?utf-8?B?aHliaHY0eHFJaGZOaFNDajBuNEczRTlKRkVZamwvTzh6RHhvY0dmbDFqbk5v?=
 =?utf-8?B?SllJZGJuMldWd2hFV1JRRW9NT3RtakdMdEhOUjZsRDlkemdmU1VKZkNUQnBk?=
 =?utf-8?B?SzErMlJoR3hGRVRmYUhCOGczUlF6N1lQNXRUSTFxU3RqYk5GN2lGQ2VEazV2?=
 =?utf-8?B?cndLYUtoaFo1cHdvQUc3ZEtUcFprL0FJRENJcDVwa2ttVWlkSVEzU1RXcm1Q?=
 =?utf-8?B?dCtaUUM5NmFhaUtNK0V5Q0c1cUpjZWNlakFEYVJOd29OZzJmWnhOeG5WT2Nh?=
 =?utf-8?B?bWNjZml3NzIyT2JiL1dEL2tuUHFKZm5PVGlSQyswMjBoNGtPbm9Bb0V0OEVT?=
 =?utf-8?B?UHFiK2piSEdWZjVBWnFWV0FscUVTMGpZcHRVdVJ4REh5OHIxWm00V0p1T3F6?=
 =?utf-8?B?ZWxmQks2WWJSS0ZVQmUySXVORkk5b0J3U1JoK2phWTltY3lDdTJ5RWRwdUJP?=
 =?utf-8?B?Y3FkS3k3L0VEQmJmcXRlRTQxMHVtT0Y1OU1mRnBNWmx6cXowdlFwSi9WRnp0?=
 =?utf-8?B?MmNEY0pIc2djRVhralF0ZFhmcEplL1lhN2JuRTBXcU1BZ0VXeGJjR3VOZUhJ?=
 =?utf-8?B?NjYwMFdnejk0UEI2a05tZTh5VjhtNDFDL2FBdklKREVuZGYrWHlZSWNHTWV0?=
 =?utf-8?Q?inaoGgM72pLR/?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 462903e6-94c1-45d9-f6b7-08df61e17d54
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:20.9702 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 07/10] package/gstreamer1/gst1-rtsp-server:
 security bump to version 1.28.10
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerability:

- CVE-2026-145197 / GStreamer-SA-2026-0109

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash | 4 ++--
 package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash
index 4bbd63b8fe..82b1a2e942 100644
--- a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash
+++ b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash
@@ -1,4 +1,4 @@
-# From https://gstreamer.freedesktop.org/src/gst-rtsp-server/gst-rtsp-server-1.28.9.tar.xz.sha256sum
-sha256  b87ed564d857a226a3135bd2c42eae7b40eb64031cb9cbce124722af92cc8b9d  gst-rtsp-server-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-rtsp-server/gst-rtsp-server-1.28.10.tar.xz.sha256sum
+sha256  ca9704ab8a7806e30bb1d090855958f14a812e4f40af38327e7562940d9d0105  gst-rtsp-server-1.28.10.tar.xz
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING.LIB
diff --git a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
index 58b7c30dc5..68600e3f10 100644
--- a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
+++ b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_RTSP_SERVER_VERSION = 1.28.9
+GST1_RTSP_SERVER_VERSION = 1.28.10
 GST1_RTSP_SERVER_SOURCE = gst-rtsp-server-$(GST1_RTSP_SERVER_VERSION).tar.xz
 GST1_RTSP_SERVER_SITE = https://gstreamer.freedesktop.org/src/gst-rtsp-server
 GST1_RTSP_SERVER_LICENSE = LGPL-2.1+

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
