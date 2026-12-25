Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653C1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 03:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SlQdUEGx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FVkCh2Bg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3625C80DAC;
	Fri, 25 Dec 2026 03:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OYJpz-J58Xpq; Fri, 25 Dec 2026 03:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0DF0280DB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798169260;
	b=e7WOVSq1D2OpWrky4908vNgZqhxk/TnU+kO80sFigIvnMFgGbIHuPlMecW5u+h/h05AU
	 giQ1p0OSHG7+v4BEnz4AMcPBKt6h4dARfnZXLkozTPEJHxBn/fEE3nJtwauwxwAZZdZtl
	 CYXZJcC1YZ1iRlET8ZkGDFzlHUbNMgN5LqKTjj6cjf/wOLaSQ8yCInSzlXEG6cZqtlMkK
	 nZdGdRYRCfnBgGmlMh2i0Trntv0M2aa3zVSKWTx2sLqeJHiogMoJIS98W9QgzhA5ahtGm
	 Eh/EKM3kyyk/Wu4h/nqr/LtuVMPSfJ/+pOY+hJdUXMJcmNJ9ZrkVry3GRTSfRQhZI2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798169260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:X-Originating-IP:Date:From:To:Cc:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wJAdl8pQuzQMUosGKKeAgohE+oBi94ZaTuQyyFbCvuM=;
	b=P8OaxrFsHtNCxBSMUKMfFxZJBX6DD30eBH5L30YBj3j8bwnDpNBX4lCLMNDaZJt4RO8U
	 fd63ucKkG5l+aT90oIwEEBUYuox1OmDUQL6zy2J89/LlHYgDMPeNIF2nYUfU+6+OwcaIa
	 NGfNCSo9R9F9Zq8Ei9VdvvuCVC46tfUxZTUH3MMyc6N1IHNNk+EQDJekBlkQaYKeEGEtU
	 GC3ekXBNV9bmj68R066v+oj5an1H1CwUNo86Z+HUwdkxQhcEm0t6whauHDdv4v8jDGMgw
	 2n2GtNO+/apu9MryC4k7/veRWQBZcJx/IQbJ3YW0feAzLuctdLx+vMSPophPaJMxNvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FVkCh2Bg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798169260;
	bh=wJAdl8pQuzQMUosGKKeAgohE+oBi94ZaTuQyyFbCvuM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SlQdUEGx3bT+WoMcKyTzjbPDdKqnXPEZsbHB4/QROpP9LQJur/9FFMmLscdmsV65I
	 35GpaSZ3jK3gMhimzQE6nTf0uNJAT+RH44qO4rzZlmVk979tVlZ25xbhTxayecO9rC
	 QJxNH9tkqmUnqRuRAIZGgKAyBGmC/L7kbIz2xHhUziaLxDv5jGTwkVksHork7w/OSi
	 ydRoQiGZWnAX70aQNQRy2sbijECZE+Wv/bgsHoKeSYnmGKo2349EwIB62AvbluKOD8
	 G7FA5a1eNKfzRD8SHC4Tz6iAVbycwNWwFVib/nOA+2xVx+I/ZjwORd3Cb6aLxOOSKR
	 m+7bsffxAsY0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DF0280DB0;
	Fri, 25 Dec 2026 03:27:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C62D63A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 03:27:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ABFAD80DB0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 03:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwFg9NhcxMcV for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 03:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D011180DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=220.197.31.5
X-Greylist: delayed 375 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 25 Dec 2026 03:27:36 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=FVkCh2Bg
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.5;
 helo=m16.mail.163.com; envelope-from=tianyuanhao3@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D011180DAC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 03:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
 Message-ID; bh=unO7zGWl0GVY7v7iPj2o1pdeqakx2hgaf973zPC7NqQ=; b=F
 VkCh2Bg/ygzQuu8c1ZDA9itmWvxN3q5j2Gq7TWbpGN25OcJjZLZuYEDimGp6C0Jc
 Wl9TDI3srAWhwAd2W7tNXbfpcW7Y15dz+R3gq007eQdSbtfRS/YF8ubIkALqprZn
 tgU8l7Tq1TlD/6YGDWU1hK0tsWagYM2S8d9UEwwJfM=
Received: from tianyuanhao3$163.com (
 [2409:8915:2047:2c63:1481:f5da:e36b:2187] ) by ajax-webmail-wmsvr-40-145
 (Coremail) ; Fri, 25 Dec 2026 11:21:10 +0800 (CST)
Date: Fri, 25 Dec 2026 11:21:10 +0800 (CST)
From: "TIAN Yuanhao" <tianyuanhao3@163.com>
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <179806118337.1039469.17180848053195074822@benettiengineering.com>
References: <20261008111307.4307-1-tianyuanhao3@163.com>
 <179806118337.1039469.17180848053195074822@benettiengineering.com>
X-NTES-SC: AL_Qu2SCv2dt0As5iWfZekfmksSgOg6X8CxuP8g3IRWO5x+jCvr8Q0YY0JAJkDp6eKSERuJqz+ocwhf2PlUXq1aYbkJuY+I4SgG1eqg/8qHEaObfg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <3ee7bfb4.2dea.1a2ab377eb1.Coremail.tianyuanhao3@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: kSgvCgDHz6sm4S1rvXOKAA--.8642W
X-CM-SenderInfo: xwld05xxdqxtjrt6il2tof0z/xtbC-ganNWst4SY9eAAA3u
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
Subject: Re: [Buildroot] [PATCH 1/1] package/fakeroot: add patch to fix
 build hang in Docker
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

Thanks for the review and for testing the return-value change. Yes,
the check on cr_ret is intentional: errno is not cleared on success,
so it can hold a stale ENOSYS, and a real failure may be EPERM.
Checking the return value handles both.

Non-reproduction in the reference container is expected. The reference
image is based on Debian bookworm (support/docker/Dockerfile), whose
libseccomp2 is 2.5.4. libseccomp's syscall table only gained
close_range in 2.5.2, so runc can resolve it and installs the allow
rule from Docker's default profile (present since 20.10.4). With a
kernel >= 5.9, close_range returns 0; strace should show
`close_range(...) = 0` there.

The hang requires all of the following:

- fakeroot built with close_range support (fakeroot >= 1.35 with
  glibc >= 2.34);
- a kernel >= 5.9 (older kernels return ENOSYS, which the old
  fallback handles);
- seccomp denying close_range with EPERM rather than ENOSYS (Docker
  before 20.10.4, a custom profile, or a host libseccomp < 2.5.2).

I reproduced it on Ubuntu 20.04 with Docker 26.1.3 (focal's latest
libseccomp2 is 2.5.1, which cannot resolve close_range):
`fakeroot id -u` hangs with `close_range(...) = -1 EPERM` in strace,
and the patch fixes it. To verify locally, a custom seccomp profile
that drops close_range from the default profile's allow list
reproduces the hang without the patch.

Upstream fixed this in commit c911a705 (MR !36, included in fakeroot
2.0+); Buildroot 2025.08 (1.37.1.1) and master (1.37.2) don't have
it, and the hunk applies cleanly to both. The loop only runs on
failure, so hosts where close_range works are unaffected. Could we
carry this small backport until fakeroot is bumped to 2.x?

Best regards,
Yuanhao
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
