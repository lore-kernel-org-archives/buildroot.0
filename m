Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D20606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V9MxhueK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 316FB6066D;
	Sat, 26 Dec 2026 15:52:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C5lEYDiMxQ7o; Sat, 26 Dec 2026 15:52:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5845460616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300330;
	b=rEd5hoKUYp2engmdiLR3Hea2k/2ha42lxvq4dKzBAJjrQb5awnOwi6TZ2QJ30sri0OBq
	 qL/nKVTtc/oTsK+OrDaSmjYFi8YjciPErQLpgOb/jjv0veLIKochURH8tJ5skIKnWok2e
	 i53Noj+Jv6FCtNMK1q1B8oKjjYYF9Sk7TAlQOnq2VnceOcV0vstuLb4m80jsEsiE0J0tB
	 251O304egQRZfiUf4dMbhBEZbpMqrabnnazrdbhN9oeqsYufNlycLNQGD6cgvdAadtix4
	 H/9IhYn6wkOJg8/lU97fxAx1J+ripAWLMwQMkHSVbqjjVh2pI8uEPc3YyjRPQ+cjnxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=arXUjAELS52nOQtKHJsq4ZLOxJ6sIJhI77c94V4Rlg4=;
	b=f52VOFWxW0RTI2UZ570LtanGZo2DNGlJt8yc7mUO6YrC6nmEO1qirBs27+F71M/Gxrtl
	 5boEb/mI+HX8Zh6CcZmJiMisG7GfnvJE/C4pd+eivHXBOp9HOSNjIYFz2WGV+FRaq61he
	 WrHrG2Kc0gth1jLwuX5hr7D45jIlnna9vIMki1VjN55MFAp0FCZsI0+dz33kXpLEDcje6
	 MNs3UtKLmq/YnrhMoAB/+7ZhUiEYmFaT7OFPp7jabibEVRN6oJ2/ZN3YYVh+XfbiKsA+H
	 VpzDEU+Oefqy16HTFirG4GNS36q3d2VYaflwmnROoU2mx77CEgJbjE98LJAMbIzSrtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300330;
	bh=arXUjAELS52nOQtKHJsq4ZLOxJ6sIJhI77c94V4Rlg4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=V9MxhueKgo20qPG9PbvLz/C6MGMr0/UfF2ydd7aSic1z6j87W5IVBZhpO0F7H+Cdp
	 0vB1Vgqz0eL4j5hhgiY3jxeYdo4rfS7nu0HkJUJQakhq2571MPYD4X2s+smhTg4CBD
	 b49R7KXwYgQ0Vg2UU3Ra2tpDEzSbUN2UgOq4m4i4/3rT9c9W1/LQKgMRW4fsX7V5Nf
	 6ticNCkCuUZZ9+N3zMH+v2Qpqe10ECS8Ky3+KAvY5VWLsUNQ2u6cihgRVmroTufFsw
	 HECisbHIuamPgGtmZjwtYaguhLCYfdpPpLEF4sVCosgyPjNIeKHoU7o0ddQo7XO7sb
	 bFuIW/hag4zog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5845460616;
	Sat, 26 Dec 2026 15:52:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E9E475
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:52:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60C5540600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:52:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DU9piQQCS-gZ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:52:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6341A405AE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6341A405AE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:52:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 30D75C07289;
 Sat, 26 Dec 2026 15:52:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 37429608A6;
 Sat, 26 Dec 2026 15:52:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 10BF811550051; Sat, 26 Dec 2026 16:52:03 +0100 (CET)
Date: Sat, 26 Dec 2026 16:52:03 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julien Boibessot <julien.boibessot@armadeus.com>
Message-ID: <ay_inpdoyTluQrVx@windsurf>
References: <20261123144124.3278014-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261123144124.3278014-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/lbreakout2: remove package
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

On Mon, Nov 23, 2026 at 03:41:24PM +0100, Yegor Yefremov via buildroot wrote:
> lbreakout2 is dead upstream: its last release, 2.6.5, dates from
> October 2015, and the project page says "This game is no longer
> maintained. Please try LBreakoutHD instead."
> 
> With GCC >= 15, which defaults to C23, the bundled copy of an old
> gettext fails to build when NLS is enabled, as its K&R-style
> declaration of getcwd() now means getcwd(void):
> 
> dcigettext.c:141:7: error: conflicting types for 'getcwd'; have 'char *(void)'
> dcigettext.c:531:17: error: too many arguments to function 'getcwd'; expected 0, have 2
> 
> Rather than carrying local fixes for an unmaintained game, remove the
> package and add a legacy option for it.
> 
> https://lgames.sourceforge.io/LBreakout2/
> 
> Fixes:
> https://autobuild.buildroot.org/results/f9f2b60d894c99715f376f6b3a3d64fa19d46a97
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
