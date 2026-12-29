Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25289606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VjUHhz8s;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=GJSIXJAa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E463040430;
	Tue, 29 Dec 2026 16:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T1_Ph4xAmf2b; Tue, 29 Dec 2026 16:40:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EB88F4046D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798562439;
	b=qhxAil90OggD4Lu05jBgycP4dawaIkVZz05d1zb1QmXIcwMD0Y3XeX/XWT0dW2WbxCh1
	 giaGCoG3BAANKhY/RJlxb6XbGSXZizIldcBCBWGtA5lvzle2xsD/trB1AztnP3L1+1Q0+
	 84C8WkmhGb2rKMuywFpjkNh6hsKL6PbfroIOZJXbV1COd2etqsNpfpN1GC7RevsFxyGkm
	 PohFiBuO0g0ZWCSDVgk3UIgbsuFsxPueF9cHIXWf3UwSxO3CJWUk2x0Ck3YVOXRh9/sHl
	 7mgC0rfM2uHFzkJQncaqA/UKHVByHaKAmUF3W8m5astQPtSHGCQsQc1gWi0sLOKFznQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798562439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:From:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=t7K+/JzspY5kLuwL1D1JNvpIUKg5e8jQ5lC2eS1ZMWI=;
	b=FHE/FvOvRiZHQamT4+A+MJry+ubw2WeXK25uF0HDDb9c4r08VQ6kOQlOXVUnGIP81/si
	 Gi9f/d4PbepAkJp+FqcLc1Vw/nqXUK8xLHMZEsSygPP+TMmezEMOntBdhFJrd6Nmuzq5C
	 vcv/i8uwFFxzeLiuPiOUlaajr6wI2BB1DUpf4hakiN/T/ET3BANUiP9VOLY+bTBajNdPX
	 OdwsgpNOzuOMLQMnFF7oHQb/6ScmW3sDds/WkGKTtBEjQimnOOVnhWy/caB7CCS3l2j6+
	 oBiarPQ8a3W3DHLYCvBFKQrMIyWmTpYcTEgiaIS74G+J2OVkxQYPFsqkEgY5CTQhjhg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798562439;
	bh=t7K+/JzspY5kLuwL1D1JNvpIUKg5e8jQ5lC2eS1ZMWI=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VjUHhz8sNgFdR1k8n6fIiKfeQJZNencBoRPBJPFILaWpv4RnrCI7s7MurJ8/TXCxE
	 iAJshARRRmoOXeGYxtVRpbLpm+syzjTUTb32mPcvUGl41qmI0+TA0QoAAwbrDgIJAw
	 4OLRRKHumdOjgI78XR7h4qvqal0SXmQGz/MDISjegE/yNV9FsInNQvYOpAZB3MVDQF
	 7JoUfX/n5GpLkZN/hG2oQBXB5lUaEwYSjixBALQ0wgI7EDyDnUmtHHFHcg5p9gO8TM
	 cU2MXyWamKeJDs/1g4DfEkvcrAwJz6VV3r9A6gVGIz7AJCvhljNI8JA07g6sA7ejI7
	 97/sFGFRP8KBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB88F4046D;
	Tue, 29 Dec 2026 16:40:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 683DA296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:40:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E38E60728
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:40:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NGAAl63mWnVq for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:40:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ED28D605CA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=114.111.35.240
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.240;
 helo=cvsmtppost28.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=GJSIXJAa
Received: from cvsmtppost28.nm.naver.com (cvsmtppost28.nm.naver.com
 [114.111.35.240])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED28D605CA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:40:34 +0000 (UTC)
Received: from nv1m-hmac-real-11 ([10.174.201.121])
 by cvsmtppost28.nm.naver.com with ESMTP id y0lX52wDR-GT8CjmaISZ9w
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:40:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798562432; bh=0ewCZqb0jMyEUrJLg34OCZ4irbjsH1ibGMuO+o2gaJw=; 
 h=Message-ID:Date:Subject:To:From:From:Subject:Feedback-ID:
 X-Works-Security;
 b=GJSIXJAaMMAWZU2Vkqd4BZ3rF6/JUbyQnGUTCjP9YqfPCP/83mfRSDV8bRtWnMqv5
 GSJyxco2/ULR2ss85jws/8FJ0R/NcvbqWi6hfSqG4EWw+4AWv5NKY7MHVVWsPH+pW6
 y1WCjHuewIvNRCzkKS5dyhuYQMcfJ9sns0dsuS35GwSoB9XWdGVfYqaTxQjCCryN9L
 KP5znfNdAu5FDUhwXLLTkkR6EcPZLkXfw80Klk39aWygYNf47/9yGSrNHOv9yJ39fX
 TMnUi08EQj9ESzRGA6D4/7zu+wjgIB8q/wIh0rx0qsJnheYoVsCwTr2LbvlQmZyUqK
 jXWlKFAkfqqGA==
X-Session-ID: NWmDLlmQTOCzd+aFPnzICA
X-Works-Send-Opt: 4qRNWNkvjHwvb4enW4e0bqb/aBmmjAkYKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: uwYrFx2lFqJZ+HmZKqtZ+6E=
Received: from [172.30.1.76] ([125.132.232.68])
 by cvnsmtp004.nm.naver.com with ESMTP id NWmDLlmQTOCzd+aFPnzICA
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256);
 Tue, 29 Dec 2026 16:40:32 -0000
Message-ID: <1e4a9955-f864-475d-bb0d-048f3948083b@naver.com>
Date: Wed, 30 Dec 2026 01:40:31 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Adam Duskett
 <adam.duskett@amarulasolutions.com>, Adam Duskett <Aduskett@gmail.com>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
 <20261227144116.80740-1-angelo.compagnucci@gmail.com>
 <azGR_caTiHBvOmD-@windsurf>
Content-Language: en-US
From: Andrei Cherniaev <dungeonlords789@naver.com>
In-Reply-To: <azGR_caTiHBvOmD-@windsurf>
Subject: Re: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from
 buildroot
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
X-Spam-Status: No, score=-2.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I see status "State Changes Requested". For me not clear what it means.
Should I make any changes?

On 28/12/2026 07.32, Thomas Petazzoni via buildroot wrote:
> On Sun, Dec 27, 2026 at 03:41:16PM +0100, Angelo Compagnucci wrote:
>
>> Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261215022635.3586265-1-dungeonlords789@naver.com/
> Thanks for the review, I've updated the status of the patch as
> proposed.
>
> Thomas
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
