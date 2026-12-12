Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6844F606A330
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X/MXr3Fs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33BD6606E9;
	Sat, 12 Dec 2026 14:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M6fzZ_jht3Rx; Sat, 12 Dec 2026 14:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 618FD606AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797087285;
	b=LF8k9Zbik15ekkdTQJ4AGrXLchRGDgqUHiZZhXEiMaxbuOhBryPEhdQfbK3e/emG9S/u
	 aLRRWq9lj4M2b/j8iQw1x/8DN2iKcsIX+oDyrsSx2RCnZMp/eAWyx5kDYBJo8VNp5GyUy
	 uBGH1pVFS2R7L5c2WDUXnCuv+sOJFxKcihZeDAuI07R2lTjUI3kmBfCQvOCiznJ2F0zlL
	 LHoDzDo/mNkBW28u8L3j9Ksscx9fgbmgX7F12Gt4VqjcNVNit8Mox77jXNJsSauNN/t9g
	 yBy38jJHxzEibBjCQu6hh9wLF9+Q+XXA9b36hh47ZqlVPJOpwY14q8XbLrTyb9IVcog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Cc:Message-ID:References:MIME-Version:Content-Disposition:
	 In-Reply-To:X-Operating-System:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=CvomcIGaYD87Z2qwEnR3ZzNnwCHGSZoehL7F2zB4h5s=;
	b=GhmiAkrLtbyEzQFuOMFy9FN22lqlcCRO2omjfZU00vojuCqfvItHLV3zHQ7nxzOeNu/G
	 F1KIjIO/BlrY1WD3koufMrliYsClwOIjkwHJpWBvLxkvFmD4cBrz9v/kdphl9lipIIZT/
	 yBQ2Fci4Yw9Iu2EBTYnJMF2/utFxi1bVLRTVI2NFOFoIMLF/8LcEVv3yAxKpyqaZdeUav
	 lxdiDIKoHJiP6/wQG+nlc6oK9zajhtiTzDQbcDIURIdCqCuiEAFtLEAOu16hnoUHMHXll
	 cPAzDWw77zGMa+KKkZK2hhSyQleDZrGjoVIdDJE/0zdmo3QxH8VpKirvmD89Ap2Oltg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797087285;
	bh=CvomcIGaYD87Z2qwEnR3ZzNnwCHGSZoehL7F2zB4h5s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X/MXr3Fsctz5HXI3fSEASkod4yVFz6HufJ4xyKy1OHyvFxh9BfonVCDDpZgrNIFlr
	 ulJ48DnlmV5QFMX2i3rpGHCUGbyNwjfkB1P9zWb/WgeIkWea+Kgwk4z9RnkIin61gR
	 1vujXxGergFF3Y3nOsg0k8jqGHrETEtPbQN/CEFmY/xYIOxek+jws6GIrL9J1tpMOP
	 PBOzk0ip2oLRmytthJCTBf0HIqOafECOKjIXgLmqemZOAhTvfNPezcwwIxMHTR1XP7
	 IoRP6TOv1qIj7Qi53TN3IhtJ5WYiMLNDqAwuE4K66Cr5Sdc7mxwKBc2wid7lHOxaMs
	 7qbGB9iBG3QfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 618FD606AE;
	Sat, 12 Dec 2026 14:54:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E52A364
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2FADB400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jp7YxbukCtdA for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 009D140098
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 009D140098
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:54:41 +0000 (UTC)
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 6D0E331E0D18; Sat, 12 Dec 2026 15:54:39 +0100 (CET)
Date: Sat, 12 Dec 2026 15:54:39 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
Message-ID: <ax1gLxEyecvkbywl@waldemar-brodkorb.de>
References: <20261209185428.22225-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209185428.22225-1-giulio.benetti@benettiengineering.com>
X-Operating-System: Linux 6.12.121+deb13-amd64 x86_64
Subject: Re: [Buildroot] [PATCH] package/safeclib: fix build with uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

Giulio Benetti wrote,

> uClibc-ng exports isinfl() from libm, but its <math.h> only declares
> __isinfl(). configure only does a link test for isinfl(), so it sets
> HAVE_ISINFL and the build fails:
> 
> str/vsnprintf_s.c:558:24: error: implicit declaration of function 'isinfl'; did you mean 'isinf'? [-Wimplicit-function-declaration]
> str/vsnprintf_s.c:558:24: error: nested extern declaration of 'isinfl' [-Werror=nested-externs]
> 
> Force ac_cv_func_isinfl=no with uClibc-ng, so that safeclib uses
> __builtin_isinfl() instead.
> 
> Fixes:
> https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6

This issue was fixed upstream in uClibc-ng:
https://github.com/wbx-github/uclibc-ng/commit/4d4a92707e06d769ccd9293591f94278933984ad

best regards
 Waldemar
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
