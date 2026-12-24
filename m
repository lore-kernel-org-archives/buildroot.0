Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C559606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nT7FxPy7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 239F6606E5;
	Thu, 24 Dec 2026 09:37:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ks9172za9MY1; Thu, 24 Dec 2026 09:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3E6EB60B0E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798105029;
	b=Fv9GvnEnnHFjEOG55b4nc5EYvpKGSiXpUIX+NTYbEU/IeOQ9nSEMuiBtpa69UPIft38x
	 VfrwihKk3l7W1sRPfBL6UT+nDRt0eeXm4TK8o+uiz6SduIPtm96H0nqxJql/j/tWv9kxK
	 GAkKM3s+D3x5G6DC+O897ef4QHYcoXbwcRFs5UmN7Kk9sABbx8t9nQHRnJHCGB4cN130X
	 VlDYtwIZKIxLyqYP18aDUqJn7MzcCtR4B4kZS91pfulFDaMX48agUoGxNnlBQa53UTT/n
	 xqza023ni6oEJlePp2qLBdMrHuO2SXAW6pgJo42dTKpyS0YSszkPm7KULcyCaiRTSRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798105029;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/FejCwlB2v5xS8abVY9mY+d83xbKXgqTmZtKLNJkFX4=;
	b=QQGqjLIJOKVtghUYmU4zhE+hNtdoXN50KGktckxzKHT+U8fT9gEzR2PeePdKpwv+mIi/
	 4CceS/QAamaANL5u35PpI9wLeE4T8jUlzFDC6YTknjkRrAA1J39gSzpH1RS/OD2H157A+
	 /bNo1IU0QrYxc2lHKRP82n7PqDj6n70C91ipHvA0ULqpNdWoC/NB2MP6NHIPTkdmqXJW0
	 /+ZBlPz6yvthT/LMVRL6I4uoW+KBoEVrNfic24QRixWmn3vvFNbk6Cs7ClMGph+LHQAv9
	 tW7wA5sIHEqzXDMtp/7JO6qViqDDCxWmDoZgmRK3H9S0uxZPen0E4GIxDUBNIQkxfiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798105029;
	bh=/FejCwlB2v5xS8abVY9mY+d83xbKXgqTmZtKLNJkFX4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nT7FxPy7X1ISlgwvxusRQfeYW2qntNSPW49VoWyZ4Wl9MOhYW/JTZge5yt7GxraQY
	 IC+jxHRkrSbbfNooWAmuFN8189tTfk8FMRFn5CCdBz7H110Wifma6b723/8swF6YaG
	 yv8ZsFSnKwE2tz7qbofUC3bjyoQl3BedHzA3GppRLsR5hslCsuaRxxIN6Px23+anef
	 4VJG6QXmwOsKYzNacCVBYeJ7MWJV3KpZ6yLdVlROMG1fJ0a7GyRCc4rNjdCOiZz5EC
	 SD+O5r45iflXV9ClfLnOj+O6HpUh2A7Yg7jROyz7b5WxbPGZC+fOBfJpIxgNfKTBCK
	 IDzVWVWJ1+rLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E6EB60B0E;
	Thu, 24 Dec 2026 09:37:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 734601A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:37:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6BF17400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:37:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIXwVsmXkPCM for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:37:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 936584008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 936584008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:37:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3B09DC0D617;
 Thu, 24 Dec 2026 09:37:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E9A63604ED;
 Thu, 24 Dec 2026 09:37:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 645F4103C0F9C; Thu, 24 Dec 2026 10:37:02 +0100 (CET)
Date: Thu, 24 Dec 2026 10:37:02 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayznujZzbW6PHGO4@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <287f57daa65a2f47b000d297c4d69d4ea28bdc96.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <287f57daa65a2f47b000d297c4d69d4ea28bdc96.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 05/10] package/tpm2-tss: fix FAPI build with
 glibc fortification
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:51:29PM +0100, Giulio Benetti wrote:
> The FAPI implementation defines its own vasprintf(), which conflicts
> with the always_inline wrapper provided by glibc. This breaks the
> build with -Ofast and _FORTIFY_SOURCE=3.
> 
> Give the helper a private name and make it static.
> 
> Fixes:
> https://autobuild.buildroot.org/results/81f9a16698e1117530ae3ad77630a7f761216af8
> 
> Fixes: 89f3d90e24bb ("package/tpm2-tss: bump version to 3.0.1")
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
