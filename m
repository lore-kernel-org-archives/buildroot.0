Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F057606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QGj7nZsA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 195A360651;
	Thu, 31 Dec 2026 16:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BJ8R8mYxyJVg; Thu, 31 Dec 2026 16:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 370AE60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798736261;
	b=eG/rzOyE1Kz+v+XggACPlZsHmVgQQUtb66BjbqZ04yGju/HVOOD7s8JyHhtAyTQFMADF
	 beJR52bDSt3aRzyM+Uw30IZ2VGk8oqX2HUSxT9ttBFKif78F5uV4f0Gv0Bhkq6DfWjaaR
	 YdKxT+Cei8xLe5uje5Zg1vaz71xhr978FR9f1sTwvGfcmVET/YN+8Ykl0QAUFjQUQ/fVg
	 lVHU3/xT6AZKZ2SrRkPkIIgtkzZ033S5JHPNoeHAtpt++58D6Ks06ros2jLKlZWQ8CZRD
	 5qZAWzFGV4vzJMCJMZVxClNwYH5fV4qyDxttkBMFNh8lwV3/fNvko3eGQursSoIS8AA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798736261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GTuddQaQa2nJC4eN/7DDGnCGYVxadC8eDseMm9BQy9k=;
	b=cX2UljGWHRjD1hYwzKBtEKZ/bwRmtbp/NbriX44AFutqePpyyx0w88QapjcKJFQlqUeN
	 vRQeHLYL2POYoANY6500jURvG/OXiAjBholrq6lj/DlhkVQMh+PJGJP4sv+MExfstMX8b
	 4au0pvrmEZYycRFtNXiHoMS+DMeV+d0dl+zNoNXeRcax32Bme9scwC3XeCXh3UNZKbbWC
	 h3xoHHzK+R11XifNI5/vA4JVLCfdIscqcJnfNwcCqpI1Sm+UsZZbdTVLZ7ANeCDzpxDRW
	 PlYQBzaivjokbNU7plL2D60iKST4MxeWM3WN7HPgQWobAj22cY/1SIcaOZj9OV4aZ9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798736261;
	bh=GTuddQaQa2nJC4eN/7DDGnCGYVxadC8eDseMm9BQy9k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QGj7nZsAk2neK6CcOyLeiHhlOtjKz01ul2Dqsr2P+8UNr9cim2bRLvQsHDAEp9ru5
	 3W0b8L5cQJH2YHnukiPo0VOXXzzgAzchm7SPyqUSDgWYrL/HprTCkmR6v8HJprmaoK
	 skG1nW+McG3J523Ez2nwMLeRLtzAhxGEet1+KTnT0PLaQ7tfnibtpQcOxk1do/xp2e
	 NQ064EAZznAQ58nHKHzRLRl8c07OCNg5cD3G9VqB5UODvz6pNftLmKBhDCaMKgFVZR
	 ctewZGBrhydalueEypvPSvGCP01PeRBHIPoeU7aB2Kfp0qqpOBEQTVvOq+rI+JLBtE
	 Lh30IbF8Qu2ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 370AE60707;
	Thu, 31 Dec 2026 16:57:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B4CEE2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:57:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CD2C4018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MBPF8Hzf53ri for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:57:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9268940074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9268940074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:57:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B1341C653EB
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:57:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 86BC3608A6;
 Thu, 31 Dec 2026 16:57:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C229C11550051; Thu, 31 Dec 2026 17:57:28 +0100 (CET)
Date: Thu, 31 Dec 2026 17:57:27 +0100
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
Message-ID: <azaJWpzEC5wrBTOf@windsurf>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/6] package/depot-tools: bump to version
 25e7767e91a5e7f3209c947b07c52e7a45dda6b5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:25:02PM +0100, Adam Duskett wrote:
> Drop both upstream patches:
> - 0001-gerrit_util.py-fix-importing-socks.patch is no longer needed,
>   as gerrit_util.py no longer imports socks;
> - 0002-Replace-deprecated-ast-types-with-ast.Constant.patch is
>   included upstream.
> 
> The LICENSE hash changed due to a copyright header update:
> "Copyright (c) 2009 The Chromium Authors. All rights reserved." became
> "Copyright 2009 The Chromium Authors" and "Google Inc." became
> "Google LLC".
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

Applied to master, thanks. Could you however look into Giulio's
review, which I think points a potentially valid point?

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
