Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F83C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qX5rx0H+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=C540Haio
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BF6080E81;
	Thu, 24 Dec 2026 17:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5DQitG7wx-on; Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5A42580E42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132526;
	b=PWo91SkmBUtiZhTXO6LZmjUBznodWB0xc4KtGfLRtiAJLVwDUxhzuehDUOC7UWF2+UZu
	 dPkPRlPS559kIaTsmqBOw+FFwnyqgl/dmjtSS2AjpkkrD/naMr4//Bbd0pbPR9qPvGi+4
	 hdQVqu0oQYSGQM/7Jy33t4fg+zy5ap1qJgD47yth1L7SiLUtsmAFySF24Sn97QEkbS4cZ
	 m6wPwnk07yk8MD5ttyx1llUS31YpDHrXxR6BF9/QDDJ3QZaKWsn+uYyhUTcqAamanNpXd
	 DiBBV0ce0aFAGo8z8zO64au5K+ojwRiVpMxnloGZ04T5bt2TrIsp231WW31wXKJZrFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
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
	bh=Cf7ipO4astZ4e//2jNtxRCSYx0otxeo/XoKpfjaZvxs=;
	b=aIISx9pNiFJRZ9agGibegzUMAM4ewQdHy8ytIuWa0iDxC7ppucZOCW3PSiDeakbh5GJw
	 OwrZ/wS8tru7y93Hdc03qSt0YcUMZQrACXmZ022CQiPKeI5sAlu/GgBIlxXPJHb3IfbES
	 4ErXRoVhgCo94+Nfis9X9HYgKb3DQi9EThwRdPMqmMEtVuaS+kHSoy0Zoztp4OnMXoEp3
	 spbHbn1yyydqU6c3TR/kxe53Gp97HtmU8qbHLzLJBUjJfUVw+nP3gLt5co93CjlVCHboX
	 zI2Pp6V8VLzQZ8PjYJstqPJ5bsLYbX8uMelVIxpe5V4rZjZBfUsQQhOlzhHMXQrdKiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=C540Haio;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132526;
	bh=Cf7ipO4astZ4e//2jNtxRCSYx0otxeo/XoKpfjaZvxs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qX5rx0H+vYtG0HN2aJnTVmqqNU6ehXbS3J/uARNPJHLla6vex4hkjKsS+iKbn1/3k
	 i/jwWTQv+natcbxeL7XARtwCStz8K4KEYrPLO0Jbtus8SX3dJqSBR5PEzUTCPv8nxV
	 7AG/PLZQaCQZBv52OfySKs8GeWwkZIROMDL67/Jjz1bP+SdRUqjeqAH+cqR9N3L6D/
	 xHjSeP/OLIHwnQ5YZy3KYehQabV9jcSWQqsKussv/wNdMmnotkeZvfB7t7zEZ5jY3f
	 +OiGGj/2BbGdyiJbsFyBhaUeS5B+19bBPKNgcIz++qGaBaR6waJyYoB5G3KR2OzF8u
	 McA5WA+8QxEwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A42580E42;
	Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A65F75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0C4DC80DEA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vx-26uOogpKW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 15B3F80DE8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=C540Haio
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15B3F80DE8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1obUXn9Z4Q0qO5suj68R1qPDz8Iom0JDp7Tgw8dJdqg=;
 b=C540Haio0eILsfa7OSaX+OzOi/dzzzCnnTtSy/NOcDHgq6lkqIiP7FTGy840euxpsGAb9fFx3R1Mm+Sf62LlGFboqs7Dn7YF+Zlkf7CtL8oIOIdICaaJoEKQWmiqtzurcA/Oi+B2f9o3ET8d6svqe69Va6modysXNVRzkZDHGueG+DAfDSHe/i0y9s4Y3DL4Ejv/anODl4+qbAFpvI/+v/DFImUn4w8Gtvzne79DBbvO9ea+/3uq6M1pfkU8LNjnv22/LPmN26B00eAVSe/oHM+nHfz2Yx90J4yOA9v8GbspI91XY426CcbzbhS1z3WxFTaAo6BPSOr5AvK8buOEeQ==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:15 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:15 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:00 +0800
Message-ID: <SY8P300MB0041D700C354C793DBC75FE8B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-3-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: dfb7e61b-dc89-4efd-c38a-08df61e179d7
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|8022599003|25010399006|260925184616899003|21061999006|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|3071699003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?NDNLMlcyWjhIdEl3d0M2T3lzWWxuR2lQNzNSQzUyQ2tEMWhhbisyZ2lPVm5h?=
 =?utf-8?B?QmhIUE1zbWhXK0lGUGpzRlRxSVRub2t4NzV2S0x4a2xLQlhwNHZkVDZZalVS?=
 =?utf-8?B?V1NwbXdBSm10cjZVMGJCQlA0cnFMcStxdFFMcW9GdFpxQ1Q2bDV6YWJBQ3RD?=
 =?utf-8?B?VWMzSi9YVHN3b2x3NjN3YnpPWldlMEdoQjdOdHE1MEtlcU1hUnlWdUk0L09h?=
 =?utf-8?B?eDJhNjUrN3g4TTUxSjVZLytVSzNJQzgyT3ZnL0l1bUFNdWludXorV1lYR1FE?=
 =?utf-8?B?MkI3Z2ZCUE5QZEpTS1pHYmtmSndBeTA2d2gwZ0RJa042SUNJM2hoRHp2US9K?=
 =?utf-8?B?REpXZ2dvR3VQOVYwbVVBSXFzaUJCYkVXTHZtWEZ1bTJlS3FaekpBVlA1RFZn?=
 =?utf-8?B?Q2RjL3pQSzlnaVBtQy9PM21nN1VKU29BMFJ2SmhMc1VEanNid2NSbldpV0pm?=
 =?utf-8?B?MzBuQzJiK2dCYnc3TVVGWjg1aHg5TDdlSERBY1I3TFBmaU9VK2RocGJqM1Zl?=
 =?utf-8?B?MTVLSFRLalVmNUJuemVUdnUzcDdXeUlmVjhUelprQzN0bUFGQmFCWmllN1ls?=
 =?utf-8?B?ZForM083d0NLRG5IOTFydm45TUNRN1E2dkJ4UVh4ODVlQmxudzRUSXJzRzdB?=
 =?utf-8?B?RTl5YVRCY1I0S2ZxRG1aZ1p1eDZRbnhZbnlHdXFGa3BaUzN4Vjd3aDZJZGFS?=
 =?utf-8?B?Y2NBWXJzWEE5aHhNOE5DenFKS3lDTEtPRXdUeTZTdWIvV0pPRU5QMjZJR2w3?=
 =?utf-8?B?S1MvaURISTNWeXNvYWFtSHhMWGY4cmlCdC9rNUJlcWo3QVZSV056VGxNNXpG?=
 =?utf-8?B?YmExcXkwbDJNcU9SZUYvQitGMU5ZTjlPbHl4UHZVaDBiWCtOZmR5eFNPWjlL?=
 =?utf-8?B?Q212NGJvaStGdlYrZktvMzNDUjc5VjlPdXoyOEFXU2tDY3VHRGhGcEhKME12?=
 =?utf-8?B?QVpmNlgvODFpQTB1TVRGcno1WmZsZ1hvZWEvNHYwT1FTWTdmZzFJNFAzYVhG?=
 =?utf-8?B?ME41VlJwN2Z3eDRjb3phcnVYSnZvR2ZaUGFuM2tLNGM0Mzk1cWRydXJOaEhW?=
 =?utf-8?B?bWN6N0xKZ3l0blZNSnh0Ym8zNDltejFTcmRZcHU1QzR5ZnBDdVlEdTZDb3JH?=
 =?utf-8?B?cld3cmF3cTB3MjR1UldQTllJM0NMTFhWM1hoWE83Y0hENmt0VExPcWNMSGp5?=
 =?utf-8?B?T0JGM1o0OTlqQ1FOZmRnSjBUYXhhRWFCR3RrRFhtWDB6MHdkZWxaWG9PRlBV?=
 =?utf-8?B?UGdzcWQxYkFwcXNJazNIcU81cmFyd2NiZXRiMmVvSEtESFpBRG1mL3V0VkFv?=
 =?utf-8?B?U2FWSFZDRmNZM2JyQmVFYlB1Wk50azhMS2thU0FaUzhyUlRCM09pWmU5UlNt?=
 =?utf-8?B?Wk5nWmpCODBsNWx6Sjc5cElnZ0cyQ2lNektwTjAwT1ZZV1kxRmxHa1NKUU5S?=
 =?utf-8?B?ZExyNEwvMEhubWFJOWlsSlc0TnYvaHk1eTVBTzEzeFNqbjBVVUN5OVFaaVVq?=
 =?utf-8?B?elJNdFV3SUpuSm1zRWg2L3hVQmk1a3U5UWx5enZKdUd4b2c2TTYxS3NKZnBP?=
 =?utf-8?Q?SwqksFV+seOf+n4R2Xyt42FVr3dAQJpy2ZcA6RGGO7iDE4?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjBYOENBWTg4SW4vRm5OTS8vNGY5VzFrR0s4NHpsOVVxQTRzaWc1Ulh0RGJR?=
 =?utf-8?B?R0J1bmpkVFBrM2F3NnExZlJvZUdBWGVBT2dJNDVNL1pFS1IzRkx0V0RLUjYz?=
 =?utf-8?B?YUFPaC83N2tieHRkYWhKL0FWSkl5S29sMC9tMmNNaTlwRUpmc2JFbkVSSGkw?=
 =?utf-8?B?b3llY0N1T0czWVArRlltQVZ5T0NQakJzTmp4RHhLd3pKQ09RNXFaQ0xFUTVu?=
 =?utf-8?B?TVRlNW1QdWUxcGwvUHVpTDlVKzliUEp1NFhsMVdHOHMxNTNlQ2xHVjBFYmNQ?=
 =?utf-8?B?dXRsRUlNUUNNamlFQlpUUUVUQlVHN3BDQzEwQ1VyVk9uRkFmUTIrVDZnTnMy?=
 =?utf-8?B?Wlo3bzVldXBMM0pmUkRRRi8wMVZLQVc1VnY4TmpucUNrcFJhWUd4cVpXZmk5?=
 =?utf-8?B?RlFjNVhZZmFHUTVHOWQ5SWh0OUFDWnkwdkpwTDc2c2w4REpPQUpVNzU1QXBJ?=
 =?utf-8?B?d2JHNzdOQnRGQU9kUW5xYUMwOWk5MjAvNTJSNU9RazAvWkNGUU9QTVR4V3Zn?=
 =?utf-8?B?VUxFbDJYb1NQeVFEQURvY3B3SnlSbEJPSytpT2xjSGE5NVF6Y3E1ckZuaWUr?=
 =?utf-8?B?SUdHaXZxd0NZdUZYSzF2QzBkczh2RW9xSCt2M0U4QnY4QjROR0ZyN0wxRHRl?=
 =?utf-8?B?aE1LWDJMcXlTMGQ2R2lCbHlHN1N6TWVqcmpMYjN3K0tYdTd4aWNuZW9NZnlF?=
 =?utf-8?B?QW8wbHAwMW9SOWxDaHZvbEpiTURxb1hiQjFTaVRNb1dmVU4yQVRGUE5xdTZz?=
 =?utf-8?B?S2Zqb0dUQ0h4QlMxaHFlZTRqQUp1NDg2bjNqUnVTRlhKcHBvUVBkUEZaM1Er?=
 =?utf-8?B?TjhPalUwcmRQbENRTUpCeHdLd21mOTRYNmJON0YwNytjdWkzV3VWcGd1Y0ZB?=
 =?utf-8?B?QlFhengrcGtuamlXMW55elpJcmpiYmlmam9iMSt0Y1oxRDdNTmY2TEhmdmJ5?=
 =?utf-8?B?YzRXMGExSUJGS3pyVHY0enFCR1ZRNlIzUWt5dmd6SXlTZkNtYzB4WGRRS3V2?=
 =?utf-8?B?Z0k2N3U0RGZFOWdldUdmeHROc2EwSHZmZDBtVDJTcXdLTmNuOTBqQ3Bnc3lU?=
 =?utf-8?B?R0w4Z3dac1piLzRWY2ZuTURoK1hZVkpYRlFDR1pJb0Rnd3FkQ1E2MTBySnJz?=
 =?utf-8?B?clNmMUhOYXpPc09IRVVXNG9CZXFHdUhNbW1jdFVpYmhkZXRZUG1oS09iNlpw?=
 =?utf-8?B?d244NVlTNi9jVkhEdExqcitEN1hFNytvbWs3ZklZOCs3d055MU9MZFNZYmdh?=
 =?utf-8?B?ajdoczY5eS9EelFjbG43NEFaS1dKZDRkYWtJNXhnQjFDd1BuSkJXZk9ic1Jv?=
 =?utf-8?B?NzE3Nnl0MUVEQ0VUMmxacTV3QWt5eEpDeEdBNGIxc2tFRWRtYXBPQ0hreVR0?=
 =?utf-8?B?NkwvTlhoaFFZM1ZNV3R6dmwxSERDWVN1RzVhaEhieXNXKzU3OVlSbkIzZFBl?=
 =?utf-8?B?OTEyQVV4NzRKamx5OVpvVm10Q1hhZkM0djNOVGRtTExvNklLd25xMzczTVdW?=
 =?utf-8?B?bGVaT0kyQ29BT1lOMlRreWpPdVBpMjZyS2wzbGloTkk1bTJzc2lJMVVVUnBJ?=
 =?utf-8?B?QjJOc01PRm5qYTJ6Y09VRnJHVzR2YWhRYVNXOHRaUVl3cWN0b0RpYTkrb1RP?=
 =?utf-8?B?K1NSTWV2T1FTVkdZZGphMGIweW1JYmUyck1sclZZZjhTbXI1ZzVwRmR6WHVm?=
 =?utf-8?B?QUJIcy9xa0lVRm9jWS9HUnd5RkJYNUE4eDd6bDBvNHZTaDU5cEtVR2RUL3Qy?=
 =?utf-8?B?WVN5dFF5V21oM05jV1lsWUZBbFlYSEtJdHFSVXlCUjRuQzZFenFrTU1mY2ZC?=
 =?utf-8?B?UmhRYUs0YitFU0tmTjlYS1JOUjFFZGZsVXF6ZUJ2aDhWeTdOVHlnY2hHUll2?=
 =?utf-8?Q?sxKh950cAdorV?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfb7e61b-dc89-4efd-c38a-08df61e179d7
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:15.2335 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 03/10] package/gstreamer1/gst1-plugins-good:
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

Fixes the following vulnerabilities:

- CVE-2026-127014 / GStreamer-SA-2026-0103
- CVE-2026-135216 / GStreamer-SA-2026-0105
- CVE-2026-135214 / GStreamer-SA-2026-0106
- CVE-2026-145199 / GStreamer-SA-2026-0112
- CVE-2026-150139 / GStreamer-SA-2026-0114

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash | 4 ++--
 package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash b/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash
index e19e379aad..6838cdcbb3 100644
--- a/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash
+++ b/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-1.28.9.tar.xz.sha256sum
-sha256  e518cd97483706a252e95e60312a22d23dec6f5e7673af6f5bde719c3a9ca7f4  gst-plugins-good-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-1.28.10.tar.xz.sha256sum
+sha256  1d5b4eadb355abebc73007431040802697331f50800b301369dcdbe1435ecd80  gst-plugins-good-1.28.10.tar.xz
 sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  COPYING
diff --git a/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk b/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk
index 8428d82460..89de3c87be 100644
--- a/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk
+++ b/package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_PLUGINS_GOOD_VERSION = 1.28.9
+GST1_PLUGINS_GOOD_VERSION = 1.28.10
 GST1_PLUGINS_GOOD_SOURCE = gst-plugins-good-$(GST1_PLUGINS_GOOD_VERSION).tar.xz
 GST1_PLUGINS_GOOD_SITE = https://gstreamer.freedesktop.org/src/gst-plugins-good
 GST1_PLUGINS_GOOD_LICENSE_FILES = COPYING

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
