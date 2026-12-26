Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C6E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 07:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T6Mme5eR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nefL+1UU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B371460649;
	Sat, 26 Dec 2026 07:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lv64O7yGSEVo; Sat, 26 Dec 2026 07:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CA94460628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798268676;
	b=Fqm6sg3OpStft/f2lZpbWsMCJ4arUJsd8jFd9m/Ih4n/3il+DixOQDj19LRpkZnowOe8
	 ASn1m8LFak/jgPfsUwrlkaswtkycevet+bCMBSJFMjLBktdGgkYP3ZTsPo9zqBzZcdzmC
	 KQ7fRWogOd36bXvmhk6JaU14a4cYWhrlJcPsT8mowPg7+j7+s+PCe+OtwC5NLBT+trRWW
	 mcqo4/BRBzTZMzCxga+AoAIztF/jFOfmLEHUDeoNW3hK0lknCFXQQqgenA0MkXFmcF3eY
	 XEwAE6p/yZdzYyCSG6zHzU0mTijfX5J1VAD6u1bTdy5h+d397+SKZRHin7dIP5/RALQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798268676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-Change-ID:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=PXyBK3RY3nVF3xTw0G0QkX8L/9KSy6Gsn/KW59xPNXY=;
	b=muKg4hDSlwEeO/MinLClD5taF3COqjeByKExmJRSWbmLLgFdkS905Erfyav/IBR3FvmA
	 xTlyRTBOyA0ebLrlLLwvAd3cJGrU3Nj6vskuFEaL0iPj7ZUNSY6cLVGygJA9NFtp2E9rx
	 0LFjPFx3t3LHlRFdA+PKfGJkvuIkoBOY/IZOCYOPd3HEc+CRQBxSeJ/Fxq/KpNyGp4F8d
	 wMGVrsSs7TJ8P50zh7J5BwKBzg5j7tMHf84qPNWyxh7SqqMwC2k36NBrPK8VNXmotV8E8
	 tTOYC5YadggK9W7ArPZLOIb7zXZ/GPjGJANfiargbmIj7NZuRg9ZiDM3byzvEqsS9Mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798268676;
	bh=PXyBK3RY3nVF3xTw0G0QkX8L/9KSy6Gsn/KW59xPNXY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T6Mme5eRtraVUM/7TTWDAGYZC9mlC+gLcf7xlNyepHOy7REDCmbtKriZRlcMvVvON
	 YLUeWnRBZGF8rUbsOCG48TrjbYNPE6CDZVR8jHpcwJISwfXGfRXtMywBoXYnoEepAS
	 /pzGk+J0BLGo7Cv6cAIEFCqh80MJY+1mb9+SKsY+69CYwGgu313BpAc9FyVdBYW0be
	 +vjweFJSE5kC9RjkG54mTjjs4CAvw+VQKQnKmWN6oGECCl+g8Cs/rui3BIVGorM5yL
	 CXqq0DiT8zyy+OWmU5TqlIVGE360tG/jUAyG5/ezMQ7EC2dvaV6K6ZAH43OvCOs+YP
	 yDM6GC2u7DXsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA94460628;
	Sat, 26 Dec 2026 07:04:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0301B2FE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 07:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E549A80D09
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 07:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KWQ6jR6OtknX for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 07:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1C8AB80C70
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::2;
 helo=sy5pr01cu010.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=nefL+1UU
Received: from SY5PR01CU010.outbound.protection.outlook.com
 (mail-australiaeastazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1C8AB80C70
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 07:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kIzL9oNJfIRET/MW7FwSVXJN2hzAj+Rh/nWfFYJS9uQ=;
 b=nefL+1UUVLP5J9CtOYpKdsrKXPupnKITcOgAE6ZA5JcVbrx0F82pYvGhgsnDYiFzUDd6DVIEuOmjOcgiAwI4RyCm7k67JENP4k7mpvu68BBRzq10bV9V/MoXzVnYj18yjA+jACyLqGjMt8djIndgvnVor0QjpasCPlNLp6/iT9eM8EhQc68tYIy5x/14mQtsk6cIyINiN2jRtV/xdkcqCbrFd9kcyYXgFLnHYwwFMgVJWuhafqqKhuJyavEQ7vH0CZ6J01mVoUX1bAFCksl+COWu4qyuqjaPidOGB9ItP1xXY6OuL0z6uvfgY37g0bctfHfxQgPonbNn8/1fowXh5g==
Received: from MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:21e::12)
 by SY8P300MB0592.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:297::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 07:04:27 +0000
Received: from MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 ([fe80::9d6:c1b2:a1e4:5ceb]) by MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 ([fe80::9d6:c1b2:a1e4:5ceb%5]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 07:04:27 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Sat, 26 Dec 2026 15:03:19 +0800
Message-ID: <MEUP300MB004551B2B72E7CFDBCA5E8FBB524A@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
X-Change-ID: 20261226-gstreamer-developer-a56c5d199f86
X-ClientProxiedBy: TP0P295CA0024.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::6)
 To MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:21e::12)
X-Microsoft-Original-Message-ID: <20261226-gstreamer-developer-v1-1-8c6364b88877@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MEUP300MB0045:EE_|SY8P300MB0592:EE_
X-MS-Office365-Filtering-Correlation-Id: 936c588c-1169-45dd-8559-08df631e79fc
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|8022599003|25010399006|260925184616899003|41001999006|24121999003|22091999003|23021999003|5072599009|261223233016899003|5062599005|15080799012|24021099003|6090799003|3071699003|26121999007|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ZE9XTmtLR3ljS1FRTTd0VnlJZmkyQ2QrWkNGSlR2VVNqU2tZREM1aVBkczRF?=
 =?utf-8?B?OEw1U1hnM0VBa0RGVzNuMnlJaDNUMk1EL2J1SHhNT0ZQMzg0TE5LWWNDaFVB?=
 =?utf-8?B?ays4c0ZSWlRlUHU0VVhyTVYwRncraW5oRTREamgxRGZGRzFLdFZNYUQ0UUUw?=
 =?utf-8?B?NVJkcjFuSVJIWmQ5bFQwZE1ocGU0ZDN4UG1KNzlPTWNHTWtMQ2YydEljUUtq?=
 =?utf-8?B?amlxVnF3cWFVUUpEbmpwc3NqdThUZ3dTYnh6TU1DOVNVYU1FR3lpcWpqMGtl?=
 =?utf-8?B?OEZub3BZTnRzZkZrT2thK0hhTm1ldkhUZElmcFU2WFYraDBCbi8yazN4dHZS?=
 =?utf-8?B?aEZ2alFWRGs4RVFhS04ybzFQYXE1VjR5WktUS2dNNmJmY1EzYzBwVVpsS25u?=
 =?utf-8?B?Z3kxbUlkNnl0T1ZQTjh2N1ExekZkNlVzUUtBc25LRW4vam1ldWkwV085Tnp0?=
 =?utf-8?B?TkVrQnk1RkhoMVpXK29MNXY5aXBDOG9VOWlBRzYxaC9hQzZpMStyMG9vUi9v?=
 =?utf-8?B?OEl2aDFOeHA4bkovQVd4TWROQXdCdEhTcGFHeGI3MThOTTF4L2w3WC9WaXk0?=
 =?utf-8?B?MVdMNlB1MGxTNGZvTnQvem8vUERMSVo1WjBJZFNEMG1lSlAvR2FYUGRONWpW?=
 =?utf-8?B?OVMvUDlySUVpUFhSSVdKOEpEbExFOUN2T29aL3VQUUpPa3FqNTJCNnJjTHBY?=
 =?utf-8?B?dGJ3M2pEWC9ud3dvVUNXbktVT1JBRHp0K3YwZy9RNjVkclBNeTVIOTZxUitu?=
 =?utf-8?B?bm9yZHR4Qk5iLzZ5K0luVStrNjNqMUJzVjRnb3ZHMWg3YVRsNXdEeTZFRVFH?=
 =?utf-8?B?b1hMRmsxa296QW0xNzdrRlJlKzV0MnZyUFJiR05UU09PZ0tSZ3hKZmFzSlh6?=
 =?utf-8?B?RHFBclcxK3pjUGFGczRpcms5M0tUbFJOUnRVaGtMak95cTlIc1VvZGQybUNG?=
 =?utf-8?B?aVhFVUJId2JvWVVCZUhPYmFGUEFyQVRSd05sUGoySnBwVExtM0dGMDcxZjBK?=
 =?utf-8?B?dG5TSC85emp4ekd1OTVGc3NBUVkwdzliSHMyeG4rbGhxM0xFTld2b0R3WElR?=
 =?utf-8?B?V3lmcjk1bVVxYlZQSGdUZzVyZEFUZkFGVVdPYW5oTGJDc2xXdVBPM2dtNmRz?=
 =?utf-8?B?ZmxTdXh0WU1BUE9sVXJKR0s3SU53eVB2aFpNSHhkWStmeFltTWVHZk1yMHBO?=
 =?utf-8?B?bDUzWlBEZ3hFTzRnQU4rNXFudDE2SGdEN0dhd1ZzNk9zenVhbXdNckc2QUNo?=
 =?utf-8?B?YmNqVkgvZjZDbTZHRFZsYUFCVDRlajBIZnZDM3lHN09vVkNVKzhNbDhRcG5J?=
 =?utf-8?B?elZVQU5RVHduS2xZcXNYdWVkYktrSW1LUTcyajFxaHB6dURJMUZSNTdIQmFE?=
 =?utf-8?B?aUZLUnM4cGNZUExBNHZNaVVHeFdKT1pjNmMwbGNaenlVdjJqbDlKUkhuV3Rq?=
 =?utf-8?B?VVQ5ZFVZM0ViMnBCVjNYOXdWZkJtTWo5RXI4ZTVCUXhrYmkvZE5QRTJ1T2p3?=
 =?utf-8?B?SWtGR01BdnVzbmw3TUVsVW5mMzl2eU1CWkNteEFRQ2F4dGpUTm5vNVNUQVRW?=
 =?utf-8?B?UHZvUT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmZuYTNyNHUyUVhGT3NqZjRRRDUwOFpxOERPS09YQVRuVEhYV1plSU4vUHRR?=
 =?utf-8?B?MlN1Y2dkeFZDeHF4YUlvc1g1V1ByT0hLVkZoRVpWWTBzNnJjVDBkcUtVUGFa?=
 =?utf-8?B?dHhsZ1JMbzFyaUtsQzlKS3JURnY0ZFN4eEx3bDVlZStHelJHZUNFTUZMVjlk?=
 =?utf-8?B?eUtxdHB6ZGU4dVRZUzRKaFJ1Y1dXSTN2WnpacUpJeVpjcFdXd09MWG5ZWVQ5?=
 =?utf-8?B?TlVadlhwS1lvMTY3QXF3UUcrdUQ5K3h4d0ljSWI0MFV6MG9yVjQzbmRWejl6?=
 =?utf-8?B?bnc4RWJSdndKYkZRZmlnMEVpQVdJRXF1SEJRUVFhR0x2WmFxZGFvRUdIRTVL?=
 =?utf-8?B?cHRVbmRwWTBVT3poY21Oem1JV2l4Q2M5Zktkb1MzcVRHZm1HalQzY1hSRXFZ?=
 =?utf-8?B?WFZhMTRXNEtLZUY5WGthL0pFb2FEbGlQUzZKTnhrS1E4N2RTZ1Y1TldKdUlF?=
 =?utf-8?B?a0xRUURiekRUTmJuajFJRlNZRWxYbVp5dkFlVk80NWNVUUxEV0dEL3BJM2FN?=
 =?utf-8?B?amtiVTlqVm5vRXhsQVRVZW1VOE1lMmVTSCtueUQ2NVE2bWd6MW9uaStDTUFa?=
 =?utf-8?B?NHBkM25xU0xOZlFHeGRGRzJCZXVCejB1VEhYZTJDd3Rlb2hxcktHRXZuMW8y?=
 =?utf-8?B?K21IcUVSOWhpS1p4MzN0VTVIUUtRb252Q2lIaERTVFBjeC9TV3dpblJuVEVo?=
 =?utf-8?B?a2swajZNbHowL0Zocm1pOEJaUk8zU3B0MGFTWVlEZnIzOTdIN2xMSjlGdWtz?=
 =?utf-8?B?SGJYYnd0NTErTUhnL2Z2bjgydGhhdWp3aDdrUGIrbVROVi9ZSUtaVUQwY2xi?=
 =?utf-8?B?UVBxNGVnSE10LzFzM3pFRmNweU9SUjJTd1pnVTBESDhYTjRDLzFOWE9wZVdI?=
 =?utf-8?B?dzdmaDVkcTJYN0RqUy9ZMEVPV0tCYjc2SldhdWZSS1AxZ01lVlJ1V0lQV3JD?=
 =?utf-8?B?ZGxRbk9WcmdRRWhCRTlFZjdYUldDWjl2SFgwT05RMitId0Vzdk5hUG83bzQ5?=
 =?utf-8?B?WDZwU0hKZnNEeDlmZlFJdmJxajdabW51RkpuTjZMNVVjSWVVbmpWLzNJNjhT?=
 =?utf-8?B?MnVhcEhZcTRZZjVjb1d6Y0h0aUNHVFYxMlBqekRyampEbFk1bXBVRFRSV0tT?=
 =?utf-8?B?YkNyWjJiRjNKRHUvZWVFTXhJVjVJdGtKS05ZZnFXaUI0Y1l6b2Q2dzdycFNn?=
 =?utf-8?B?T3VLWXZTd3pRaUVzcHFON0U5c0lramU1WG9QalhiT0lhNVdQemdMTys2ZWIr?=
 =?utf-8?B?c0JVVXE2RmJzelpZdG0vZDN2d2xKbG1RV1FTUjEvdGZRd3g0NXBRYVNmZFla?=
 =?utf-8?B?RmF3YUxidW1pN2RaQzBscS9YNmlJaUxFYTJLNTJXNk9jaTRCeVd6amdmQmNk?=
 =?utf-8?B?Z1g4Nmp0dDdINUJjMmo5dk5MVEtMQUJuekE1NEZOZTF4V2VTclArM3FwdVRj?=
 =?utf-8?B?TzBYQjA5UnFNaTY0ZEREaW9ERWVFZ3pxZHovQUZ0VUt1MUdpMG5qQ0hheGF4?=
 =?utf-8?B?Sk1YWXI0d0NYaEZSL2pDakVZZTRBVkpMSERaLzZ3WXdzMVprajU0U0JGNVpV?=
 =?utf-8?B?NEV6MzNLd2dRTVlMZDM1bytIa1VvU2lmY2NlTyttZENHdkhpelJ3OVFHQzQz?=
 =?utf-8?B?YVh1VHRCQlljNkxPbVF6RzRNSHBmWnc3RnVpd0JST2diaW5pZlYweVdONE9o?=
 =?utf-8?B?anFMUjZIeEgwL0xsWldlSFVZUUMxZzY5a0NwcC9YN2R5R2VQdXZ5SFdFSW1s?=
 =?utf-8?B?U1g0VE1ORlhNdCtGRzYzZnBzcFlBUHo4aG4zTnNUZ01uVkY0ZnE2ZjJlaWhj?=
 =?utf-8?B?SXFGaFV4aDlodURqRzZJeTNqM09IeWVXUVM3bWRNbTZ2aWttVVpCVWlWejl2?=
 =?utf-8?Q?R9dFx9bnd0+YQ?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 936c588c-1169-45dd-8559-08df631e79fc
X-MS-Exchange-CrossTenant-AuthSource: MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 07:04:26.5121 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0592
Subject: [Buildroot] [PATCH] DEVELOPERS: add Fengwei Tan for gstreamer1
 packages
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

I am willing to help maintain the gstreamer1 package family.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 DEVELOPERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 01880d8b29..591eec1db7 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1151,6 +1151,16 @@ F:	package/python-pymodbus/
 
 N:	Fengwei Tan <tfx2001@outlook.com>
 F:	package/btop/
+F:	package/gstreamer1/gst1-devtools/
+F:	package/gstreamer1/gst1-libav/
+F:	package/gstreamer1/gst1-plugins-bad/
+F:	package/gstreamer1/gst1-plugins-base/
+F:	package/gstreamer1/gst1-plugins-good/
+F:	package/gstreamer1/gst1-plugins-ugly/
+F:	package/gstreamer1/gst1-python/
+F:	package/gstreamer1/gst1-rtsp-server/
+F:	package/gstreamer1/gstreamer1/
+F:	package/gstreamer1/gstreamer1-editing-services/
 F:	support/testing/tests/core/test_flat_stacksize.py
 
 N:	Fiona Klute <fiona.klute@gmx.de>

---
base-commit: 997fcaeb48cacc09496849a3e199ff560869c3b7
change-id: 20261226-gstreamer-developer-a56c5d199f86

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
