Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB45606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 16:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iX098rsj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=lf8oDQbX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F242B605FA;
	Sun, 29 Nov 2026 16:17:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2RdxAlt94X7c; Sun, 29 Nov 2026 16:17:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D88AA60601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795969035;
	b=ddqcwHI8eb4w6tg8A+5CtWNVM698LcJ1c05n0+PG2Go/joufhzrAHh7q8IBxSSHbPRmJ
	 6CZGSBVKdY0DBGieZsI8GqNfpSfyPiOsXCJhs6A89ycvX7GZBErOcAXEmkGB0xfkqAH5X
	 Qa10ICoocaw60AYqzOOPzKilgmno1SuexrJs4ANdQ34JgoO+NooYBAEm9Khr5GaX3NUpW
	 sijzvx2vwmebp7TWu7XOa1FmAuH27zZhtWNzi8sGrkPvQfc2Nim69SV2wpgVyjWAAIdPf
	 LbyzLA4MfUBm3QBM+weCLbLWy+ajuegPveuoZ/jWNDupu8JAOtG3qo5Q7YAaLs19aCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795969035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vP7K13hbObNFFFkqlkoKXyzqVuBZacaFjklmSfQY0Yw=;
	b=RtNFdcqzwnqeaebPNbm2EwbjHNRobT+Uz1PssU845z66HA4IL8CCFZEA3Iqe6gkeP1Mr
	 OXVea0N4Vf11jtS36swhEv1NIRZVyozWgj71+MS9kj0wQwwVkblNzO6IEyVfdCianKUFo
	 1QsqH6UpPwRJhfMx2mNpR30ZAc/BoM8kI/j5hVe3SHf2MzDPMyzp574wXOaCzHfEjEwbt
	 o9LfJ5LJZmh0w7G7H6OgniOtZS9qPC2G2pETQ7HLvVKdvoNxyq4kci8NLMNwMHHMC8ZC9
	 O+PWicMaUY9F71EhDENRAxvKQ0+hziYuT7vAecA8CPgtmISD28G3cZ2z/zslFvAAUUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795969034;
	bh=vP7K13hbObNFFFkqlkoKXyzqVuBZacaFjklmSfQY0Yw=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iX098rsjXKdIWsLP44/LNc0cQGoAfrig+7glzwaJSFzRTd291UiSZmpsvE2PCJqOU
	 qu9K82haeQmS+EQjUvdgU0wvLbIaxJpvBe34O5YF9CkgfJ8muvo4Pplrya+x7s3AJL
	 MvobScEiEa5QpT3537YMVc8Gc3KAFfAqPJ3JLyVi21IyyGVPIgp1W5gxpgvLzjuLMM
	 Gxnd2jTf7m5Dm/hnsFPvtUm1PqjXUUM/iRVr8jWBRbE0/qTXskSERpc6zg/o7/5pcX
	 s09+4HNpYvjqXsr1OC3TbPqUSXtbFYd6bI2Jjmj2kEtX51uo8JCiCEkMSsrjYMNPOS
	 2iInJtWBI8dAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D88AA60601;
	Sun, 29 Nov 2026 16:17:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 67B459C7
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:17:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4DBF040562
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:17:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDwHp3hcJQy0 for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 16:17:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A19240556
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=lf8oDQbX
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6A19240556
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:17:10 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=lf8oDQbXe6l4fjtTe3tV1xpGdVwpKL5qaZu3a1li/cFqFHlVw4NJiKi0P6m3ooi2nE1cUxlvhxS2owKF108Hs1pzFnbqKslATd+gnigWYLCLBR8o++Jrkqc7G29tZ/v0ym/99AWnzllkW0e+h5ZC2NFBr6i4F6DuODtvzt6YyiIQ6CcHOsVh+IpA2ZkqSWfk7Oz7apIGelLHdoc7gSwc7hcZ5sazlXWz7bQngXM9MZiVRhsBA49EGYHatbjFLtgpupaBL9f7aHd3XDRYgliLzq5TW42FfJPOaAr30BPhT6Zwmlw1qZdyK6bk4ARKkef9YOGbaYpHc3uCuvIvYL5Urg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=qZtGKvAwCcmyZ2k3gb04bXtaV4oDqJ134YHC895RDYI=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1355483349; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 16:17:08 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXhaN-000000022mR-11pP;
 Sun, 29 Nov 2026 17:17:07 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov via buildroot <buildroot@buildroot.org>
In-Reply-To: <20261022083720.2682440-1-yegorslists@googlemail.com> (Yegor
 Yefremov via buildroot's message of "Thu, 22 Oct 2026 10:37:20 +0200")
References: <20260831160420.2415569-1-yegorslists@googlemail.com>
 <20261022083720.2682440-1-yegorslists@googlemail.com>
Date: Sun, 29 Nov 2026 17:17:07 +0100
Message-ID: <875wxf629o.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/attr: don't rely on kernel
 headers for struct xattr_args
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Yegor" == Yegor Yefremov via buildroot <buildroot@buildroot.org> writes:

 > struct xattr_args was added to <linux/xattr.h> in Linux 6.13, but the
 > getxattrat() and setxattrat() syscall numbers can be defined
 > independently of the kernel headers: musl libc, for example, defines
 > them in <bits/syscall.h> for all kernel header versions.  Building
 > against kernel headers older than 6.13 with such a libc fails:

 >   libmisc/xattrat.c:35:16: error: variable 'uargs' has initializer but
 >   incomplete type
 >      35 |         struct xattr_args uargs = {

 > Stop including <linux/xattr.h> and use our own definition of this fixed
 > part of the kernel ABI instead, so that the build no longer depends on
 > the kernel headers version.  The struct layout is identical to the
 > kernel definition (size 16, members at offsets 0, 8 and 12) on 32-bit
 > and 64-bit architectures.

 > Upstream: https://lists.nongnu.org/archive/html/acl-devel/2026-08/msg00000.html

 > This issue has been present since commit c804ebff5502 ("package/attr:
 > security bump version to 2.6.0"), as libmisc/xattrat.c and its
 > getxattrat()/setxattrat() wrappers were introduced in attr 2.6.0. It
 > therefore affects 2026.08 and later. The maintenance branches up to
 > 2026.05.x, including the 2026.02.x LTS, still use attr 2.5.2 and are
 > not affected.

 > Fixes:
 > https://autobuild.buildroot.org/results/10926ccaf3d3212d8816f5156ae2405b469195aa

 > Fixes: c804ebff5502eac6e7d84129bfb2becc400898c6 ("package/attr: security bump version to 2.6.0")
 > Assisted-by: Claude:claude-opus-5-5
 > Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
 > ---
 > Changes v2 -> v3:
 >   - describe since when the issue has been present and add a Fixes:
 >     tag for the culprit commit

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
