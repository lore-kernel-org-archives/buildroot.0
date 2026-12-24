Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FB3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OB0BKv44
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1226C810B1;
	Thu, 24 Dec 2026 09:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jc5IkIrSPlNR; Thu, 24 Dec 2026 09:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 32EC08100F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104734;
	b=BYssovWP0gQ71sv3pqvXsH7RUMu8nT0fYwoHEhBGmX93h8r1T+IM3RFY0TtRKD4BimDu
	 xgCMhd+bVXDKXWzh3f4vK1VlExDYmpQsE+n545ZmIXlSMLG9l5pUSO2zGmGi7AQyGadWr
	 Jumf0kV47QxWTOBboAgWH4w1/oHGwCvl3qIyAxyipBHSkAANYsZKMupFFmwdRAzM34tCU
	 EBk9oIJDiWxgovtodv4/fHw70uL6LjDSqDa8GplaRpYGxHcLygGXGonZX+cxEGRCOzTM7
	 Vi+T8efRthDIwykejtHZfnpu8EsOjxCuKKtPki1Y078Hzwe6SVEcQ9MBIWt/cMNfrBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BFC4eiYAHXN7urts8T5iBthfcSvTXTJd+jyqblZ7jB8=;
	b=J4x+72VFKJfZn3jswmhN+YtkwqFfdDI9lfX8E4RoOm6x5buP/oLTZVJ8Av8jtCtcLOsf
	 dmQ3RyL7mY62jBriF+X5XKUCxIqDMt3DduusIr6ikfGFyzB+9JLm/yH8YY9/JOU9QYq3r
	 9Jh+vwqlOeBgI4mH+NKibYNN4VwgBXZcMfJyqueqzknAf+T2Jx4QrcOzjeh9jUHlBgY92
	 Sv6t1APaTNkSK3UR+V1aDndITYvFwFzArCwU0seh6SHYt6WMEeLET/7LPGokltXjmTPcK
	 3dW3eHyliXCb4Ahn206/Y7LnKBIsWoAln+MgZYapcd1vPTHkPI2N0IgITB6Vx4zcuJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798104734;
	bh=BFC4eiYAHXN7urts8T5iBthfcSvTXTJd+jyqblZ7jB8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OB0BKv44sgLgqNaTs9WjWE/s9qdl8HuAveNOjqq/+ZxkvB1gD6p2usWT0u3rpNVqV
	 eTfWLrFs/T+EUTNk3VyAOPQIZ3b5yKSR5FAjof0SHh0ierj5rtOgIGBZSdtvIGt+nV
	 MA3aCotE5upo2poeI7q2DvvtNaev7mIcOEgnX+yr+JZfhfwE8xvu02yUIHDj7HIXan
	 zHRJTY7U3PS2cwuweKLaO+OTyVeGWXuJ8lHX/8+xBp3uuQGeZvYbBGHyMNxeODHP5K
	 /kdq2OhFJRybLwUXnTVVO48QiwZyyUxhOTksDkw6oJcArCJcLRWV+sYlKj9M7S9uZr
	 cAcsOtXIMkLsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32EC08100F;
	Thu, 24 Dec 2026 09:32:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C8EB1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:32:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E667740D32
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:32:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cyc5R-Zu39aG for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:32:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EC76F40D16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EC76F40D16
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:32:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D4DE61A1BAD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:32:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A1C8F604ED;
 Thu, 24 Dec 2026 09:32:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E01AE103C0F75; Thu, 24 Dec 2026 10:32:08 +0100 (CET)
Date: Thu, 24 Dec 2026 10:32:08 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
Message-ID: <ayzmlPrJjCzSoleL@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <bdf48729d4163aedc9139a243222414527c3bb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bdf48729d4163aedc9139a243222414527c3bb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/10] package/qpid-proton: fix 32-bit
 cross-build with CMake 4.4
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

On Wed, Dec 23, 2026 at 10:51:28PM +0100, Giulio Benetti wrote:
> Since version 0.35.0, Proton uses FindPython instead of
> FindPythonInterp. Set Python_EXECUTABLE with the case expected by
> the new module. Otherwise CMake can reject the 64-bit host Python
> interpreter when building for a 32-bit target.
> 
> Fixes:
> https://autobuild.buildroot.org/results/610aed0de910a7a8b5be996609ed575b955b24a9
> 
> Fixes: f2a3cd9ac4db ("package/qpid-proton: bump to version 0.35.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
