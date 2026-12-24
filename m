Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63655606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=slVCELRd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pjtNOSEe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A251406D8;
	Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LQL19CVO3F6u; Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 514B9406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132523;
	b=dB+U00Z9WIFKnJBRHUFX+96Iv8T+30wL5A/clCXsnEi6S1znsMSo+yPK9YL4VEiyrwAq
	 GiNYFSzdxapcI52j+PG7L9clWezIazRIzrDM/mcJNc4TIU4KPNfoogrg+gV/0ZbSw+4sw
	 D80X7U/cLGqT9gkoPQwPNU090SwNvX2CKnpXGKAD/jv9EqnkYEiyKIo2sVolvcBImV4l1
	 +8UWUyQpYuAG/4Z0oeltvHUBuRLfRuMG/PI9ZdlT88fXLnZ5X343M+EUfxH+61JduG0ny
	 4SGk7MKVwcfapHBI7QoHo4K6JEDzIdaXnNCqWp08zg+BQ4niJ463PjsSXEeG/rcawWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132523;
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
	bh=+qnbJSGZGUs/JaQwfiE6QNXYxtZwHExYp7DVnHaryUI=;
	b=BPASNOiKg0pvZV9wHTF1RMci06i8qdipQb6L+PvSUZYW+l7l8ocohGOmagpI01+6ZYlf
	 /T6q4h+Bj/qheCkSbJiR+FSP2pcAu97RQjdW/t39d4MTG7mJjFFYfJkHyzG7bbXY9Jg9B
	 I0w7qwsi5WfhtvOnGMYqceeMAWHD7f8/lWbv+WRZ/fBsn9VvLJwXa48JZDOjuWzG/brie
	 S6bir9cbXjuWhmVeFTYOWngIgHQHBDslrWpD4biJk8FvrzwDIdvS2x4oQRs58EQ1YwUm2
	 rdXX0pwtBNXCtnxgkONE7CpTYTEFCrckhiX0SN+l3HGTk2zvh6sqLgYy+pu5UPuO/qg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132523;
	bh=+qnbJSGZGUs/JaQwfiE6QNXYxtZwHExYp7DVnHaryUI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=slVCELRd9NbYlVV+1mRlsOmkF34JmAaNmH5H8FCuTigeDiXFPeFHKuKpWytw8fSTW
	 d6IOi9+S3NW35zM6sHBKDDlwX5Y15p+BsQ/ZoSBrwOnvNB1h3UQYvGTnMalUkJ9YD4
	 VYaBACMPpLMJXdNuEqMqT9Y1i+YlmnxT29yYdwBC4bENiI+I45Jm6tEx9x9qgUo6Nf
	 7zZ0AeXQujR1q2hSEtUCF2LQuo2XwOm5dqGXz1utua2UBWWPFaWDwCbl1zjSlYYPBO
	 7rnbYvE2Qopk1uIwFmjj22nXHr62/y6ERiIF4D2OydGrGSw7/dzaxIB5f+BwE36yS0
	 rtVAUTJYJHEOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 514B9406E1;
	Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EEBCB75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E0FEC80DE8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L2Y1iPHbYHqW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CD98D80DE7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=pjtNOSEe
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CD98D80DE7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UV91WKCBFX5lROdx0eidHFcDfc+kTIXN8H60PT6PT6s=;
 b=pjtNOSEeG0HrTX1yD5DHVrD+KMHQ41gdeRLRhDRDEMIL2OFmvoch904DapBJmjdwnlz2zKBOb2Pc3B6sNrYiWX/QecLpUaB9y4yxpIiTV4X0m8ha3FkjEQFM6FdmUwK0NyT0pWWSbdPEuXvWHr/ONWDGkWuKtoD57X1DJNLKQDv+CPERM8OEIKSoXV7+hPHy5nodk3Wvl7db1kgowQGzkvF6OrQ/Awfbs+wDkOBMxsSXkKTSWKilVukBeTX/UsIGMAW792UHDTX2XPsSiRSr++rt/PRgn8Yx2UUTHo9xPcyKMRacw5aSpN5FS7I4wvXzbEHaZkq9cdIa6VAZVnUlaw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:12 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:12 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:11:58 +0800
Message-ID: <SY8P300MB00418F9538BE0C2459FD6098B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-1-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: c364ab40-8fc4-44e5-3895-08df61e17821
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|8022599003|25010399006|260925184616899003|21061999006|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|3071699003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?UVQ4ZkVWamxOSkJQZDl5c2xjWVZXYXBiQVhyREJ2TWVCVVU3RHM5S1ErcEtl?=
 =?utf-8?B?eTcya1cyQmVSN2l4N0hMdHBDWjBHTjR5aDlXS2RhM0FlNldTeWh0QlB4eG5h?=
 =?utf-8?B?ZDB4Y0hpdmRyTWR2V3ZONVNBWlU3Y2pBaW04a29neGRsN05Oa21jelhFTm1R?=
 =?utf-8?B?enYvMzdxRUNXaTZKbUdIeFNLKzltRW51cW9GYWkvTG8rNkc4M0VzeEtkQm1o?=
 =?utf-8?B?ZUtPcmNRUkUxMWpzdzF4aWphSmlac05YSEdaVGdjQ2JCb3FMZkNER2pCNWlH?=
 =?utf-8?B?NmpjSDdRQkkzdDhGUFhEb0VGTUN1cmNkakN4MGprZEVNWnhHa1V5aE45Vndu?=
 =?utf-8?B?QXRuTmlJTEJEQmxOV2NVVURqZzNITGN6SElNQnQ3VVRzVytDQjBSdENGQmIr?=
 =?utf-8?B?MEhJWmYwMFMvTFRuamtDMnFSaDM0Tk5JaUNoRXlPY0JmSEFJNHMrcGczMk5V?=
 =?utf-8?B?QnoxREh2SHJBamtKWFZ6ZHJoZjdzdjhadmxuVis1RVFNVXBVdnVnZ2FoNXZW?=
 =?utf-8?B?Yk94dkF4UU9FV2gyRW9XbGVsNjhzNllvSVNqTXk0S280SFZNSzdLbzNmaDMv?=
 =?utf-8?B?NUNHRzFvd1dabmpUZCtFN0R4VlJkLzB0bHc0QTFNYXJUUWREK3YzYk9DUlRv?=
 =?utf-8?B?eWF0WmZlSWViTkFWNWY4U1ZIQXJiVTVSTGk2MEx6akFPOG9RS0EySm1Ma3R2?=
 =?utf-8?B?SlY0NDZKQTl5bXFiU0ZvRHN6NEFSNlk5NmNRdmlpekVxZ1Z6c3Z4M1FFRHE5?=
 =?utf-8?B?ZVZQaXZzc2NyTUd4VDdOT1NKWmdwbmM1MHI2N05CcXVrb0pxTnRtZVVHaE5Z?=
 =?utf-8?B?VDNUeXc4U21HbU1TWWFyV2VkRlU3M2ZWL0pzUHZmY3AxdG5IcmtOb2p5VWti?=
 =?utf-8?B?YktKa2JjSlMwc0VrSlVwbUFtTGlGdk5nK2I4M0hCZ3BIVkFhb0xlbEhkZDdP?=
 =?utf-8?B?R1hZTEkxZGxEYkEyUE9zbXlOaWxoQWRPQ3lJLzZsUVFBbm1zbEtRN21iOVQ3?=
 =?utf-8?B?VTExamMrcVljOVE1WFMrcGk2THZLWW9TR3hGcUpUWkQxUElBSExUVkExVlBI?=
 =?utf-8?B?ejNYR2srdHJ3QnQvQ1lhZUh0RnVQRFp3a0RFek5xM2QydEIvUEJVQnFOMURv?=
 =?utf-8?B?NVkrTko1TkZndjIxMFNSOGN0UElVUUc1WmdRZ0M0akJ1TFRBemswViswdWlq?=
 =?utf-8?B?cjZLMGJtbUwrbHVJMDc2WDVJcTNTeCtBSTQ3LzhEK0t4QS9PandSM3FuUDIz?=
 =?utf-8?B?OEMzUDJYZVF3WVluNFJReWY4RDg2aGFiajdnVWdlb3FmSmFzSkNKWmJPWlk5?=
 =?utf-8?B?ZFVCOXpPZXQyOWl1U01ESlhjM01PZzNUbDZ6djJ4bDd3cXh5Q1VEKzQrNEtY?=
 =?utf-8?B?WEtlRDJ0S0daLzVmZy9WdUJVL3liUUFMaTdZZFRDeFdxS3h3V2tVd2VIODQv?=
 =?utf-8?B?TWtmZ0pqT001MWNseHFwK0NVcWcyNnZNTXJtOTFrQWorWVh1SjdqYnQ2SkJo?=
 =?utf-8?B?WG1YWU9weTJGcVNCcmRmbkJuZCtlMkhyeTJYVFFZZVl3SFNheWdXS3dlT1Jj?=
 =?utf-8?Q?4Kf2tgTfSUsBjyP3TUiEb6xrzroaijgIVxSlthllpjxphq?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDVQRHREV2dWOGVUOTBiQ2s3by9kbEQzdWpFR05BTWRjWTNkelhWNEZ0QitT?=
 =?utf-8?B?azJGcGtWL21sankzWHU2SGpPR0hSZ3FkdzE0VWhzSXBZOXFEYWp3R0kvcGlM?=
 =?utf-8?B?eXYxWjZRVmo3NUVHVGpMbnlFMHJObERxSURCbWxhdlhpOVo4K09MczEvbUVv?=
 =?utf-8?B?UVAyQ21JczdhQ21wZXlrUjlBaUlBLzY2b1c1VGJhd0RMZjVTdUVXeHIyNE5O?=
 =?utf-8?B?THRXaHdUTGhBWnJVS1FnZys2My83TG9IZzUvcXRiODJ2S3oyalZzNmZXZWFX?=
 =?utf-8?B?NGkrd20zeFBBYm5PSWdpY3pIWWRlRjdnZzRWSDQxSUwvQXBXdTN1NldRZTBy?=
 =?utf-8?B?R1dDM1pFbTVpOFN5WEZhNjZFT1VFRGJjdEhCaEFYN0NaeTQ3Q09Yb3JIYlJM?=
 =?utf-8?B?WlVidHkrU1ExUEdGcm9yM1hSdDkrWHU0QnpBcEVUUURtVXJqNWRpazFqU0JF?=
 =?utf-8?B?MFVzallIRzFUR3JZS1ZEZUVYSGZRZnZ5NVdzVVU5YVY1Q0Nxdy9xb3E2bStY?=
 =?utf-8?B?WTFuQytqWnlvMEg2eFdyOXRYa3dUbWxEMHFwZWkwT3l3V2NYY2ZYN2hZK0ta?=
 =?utf-8?B?WUY2U1E3UDVjOFdnaWN5Um5randIVnVNdGgvZndKNk5iZXU0NndSaXI2N2Mr?=
 =?utf-8?B?WG9mRTR2MjEwaTdNRE9aaXdhNnJmTmlucGZkMEZibzZFUGQ2OWFGL1oybXlh?=
 =?utf-8?B?dFNZdXc1OU9wdkhIMzFwRGRMZFpBYmNYUWRnVDVFSlRqb083b0t1T0Z4MzBI?=
 =?utf-8?B?dWQ0SThVdklPWVorVG03TUswZzdJa2pZdyswU2djWEs3VWVzZm1vTWFTUHQ0?=
 =?utf-8?B?NjZ6dlBLOTBBZTNFOEJ3cWJxbEVkS1duRUdpMGtBMW5XT1VBR0xmbnd2TUhL?=
 =?utf-8?B?azdGZUJ4Tmg2NFF6MmpqT3VIcU5LMGQ1ZjF2V2ExQVozbzFNUmp5Z1hEMWNG?=
 =?utf-8?B?bTdmaW5NdEswdzJnaXU0MytsdFAyTkszdzJqWDcvK2Y1TXlwTVFhNXR4aTNR?=
 =?utf-8?B?TmQyUStVL1FuWlYxZ3dxNXMxYUFjZmtubjJsUnZGQmtUWk1laHM5VlNXdTVj?=
 =?utf-8?B?WWVtWTByU0RKV1c4M21kWVIxT0tVSzVvNFFFaG1oN3JCam5zL2RxTzNMZU1j?=
 =?utf-8?B?d09aT29lTGk3MTZ0MFI5NWY2UDdaSkYzWU5vaDQ5QW5PenNPNCsrcnBqMGVy?=
 =?utf-8?B?NzJqYnV3dmNVV0tyTXBFTDhRQVAxcE5sbytxdXFxTVMrbVo3MWdhTzhyY1BW?=
 =?utf-8?B?WEZ2MkU4dnBuRW5OdVNuUjVzWGx6ZWJBbGFGWHN6eWZVNXFXWlNma3dvekpZ?=
 =?utf-8?B?SWcxSnp1TUZiWEdnRkFxLzdDYmtkVDBJb1Zrcmo3UCtYMDZCdnRKdUJHNWdp?=
 =?utf-8?B?QXp1eWVoaUJLMDlXQ1VNY1ByWWhoQjZlci9DMEdXSkp5czFLb2ZoUGZTOGUy?=
 =?utf-8?B?Tk1ORjVVZElEb0JLMlNYRGhYakNZYlc0c1JJaVp0RldVUFpBb0JuYlhmM2RS?=
 =?utf-8?B?ZnZQTEFncmRQZDkzVkxCUjI5aWVPS0hoZ081ZnNQc2N3S0l0M2o4NkJYVWIx?=
 =?utf-8?B?djZnT3RpeVdMdGJyT095WW5XcnlYRm5nakxhcWJ6WWFkUnVNYzcxVTBHNVZC?=
 =?utf-8?B?aXBiSEdON21UNTNVQ0ZLRGNWbC9pUFFlZ0ZlRVQ3ZkpDZFFEOThRdzdCYjll?=
 =?utf-8?B?RkJkL2hIWUllTENaaDZGMHNHd0NrcFR1Mnh5OC8zWGE2cEQyVUh4WE1BZng2?=
 =?utf-8?B?VXUvTWd2ZElhUzhnc2xMNXEvTCswbGpnWGt0SXhERlRFMWRSTlVEY3J2V2Rq?=
 =?utf-8?B?WVpJTXFVK0c4RlMyZ2RCbEJuMFI2SE5sT0RlVUU4SEVBM2JscGdEN3RYMUZa?=
 =?utf-8?Q?sJglHMsgRnoqX?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c364ab40-8fc4-44e5-3895-08df61e17821
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:12.4193 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 01/10] package/gstreamer1/gstreamer1: security
 bump to version 1.28.10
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerability:

- CVE-2026-145199 / GStreamer-SA-2026-0112

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gstreamer1/gstreamer1.hash | 4 ++--
 package/gstreamer1/gstreamer1/gstreamer1.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gstreamer1/gstreamer1.hash b/package/gstreamer1/gstreamer1/gstreamer1.hash
index dde468a333..d753ee8e41 100644
--- a/package/gstreamer1/gstreamer1/gstreamer1.hash
+++ b/package/gstreamer1/gstreamer1/gstreamer1.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-1.28.9.tar.xz.sha256sum
-sha256  6dbf744f583131a34845cc641e803843766a9ba80ce00378a9043fd6d8d5fb38  gstreamer-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-1.28.10.tar.xz.sha256sum
+sha256  041320e1889a998af84084546dbc4028d977727c4b9e247e67b6716dc0e597f8  gstreamer-1.28.10.tar.xz
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING
diff --git a/package/gstreamer1/gstreamer1/gstreamer1.mk b/package/gstreamer1/gstreamer1/gstreamer1.mk
index be327f50e1..7d975b49ab 100644
--- a/package/gstreamer1/gstreamer1/gstreamer1.mk
+++ b/package/gstreamer1/gstreamer1/gstreamer1.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GSTREAMER1_VERSION = 1.28.9
+GSTREAMER1_VERSION = 1.28.10
 GSTREAMER1_SOURCE = gstreamer-$(GSTREAMER1_VERSION).tar.xz
 GSTREAMER1_SITE = https://gstreamer.freedesktop.org/src/gstreamer
 GSTREAMER1_INSTALL_STAGING = YES

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
