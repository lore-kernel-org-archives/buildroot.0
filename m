Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543F3606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eixqrpt1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CD826068A;
	Tue, 29 Dec 2026 10:24:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GMSwBbHC9_Fc; Tue, 29 Dec 2026 10:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3D4E260697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798539861;
	b=Js3gP0tiV9cj2DFyBNVOb8fMQoVx4uI2JKzkp089VdxX1aae7sM62mVIAahwGyJbWw7i
	 DjIuMBhFfnJbOvnBtx0H7uAvjBSPcJHY+hbR17pZW9Djq49hbuUw/RQog6RQ2U8ob99RK
	 OmTR6LQrVU52lFz2Ph/cx/2R54qsnsi/6qxnA2KuvywnmeuZbRspSgZ6Bi+lnGaU70ent
	 PDi/l/2i+t7am/nKme0+2r11UWQjGb0uwtUgABmUD7RfGYzZ827mUZDQwEJMRDLwzH/nN
	 wh+O37qw7mccWbFgsN/eSA5z1e2sdywjXeEoDdfmcA+QRcE5onqx9ev5Ok/IrYPk5nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798539861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2f7PPS/KlYWx2JuCS2mSf2WOqkfmUw7pzH4z4qrPDyg=;
	b=kPzHXnmpiY1X2vbJhqZCbedYMk3ZeUUX0fn+kmrUXfDunMkCYcNVIH583hHOSAfru8m+
	 na5lZze0fxLqVDOOYYPuB1FKFtoGxuAs6+N54mpUvY6bIoXuMqK2q+NEBnzt6GXzjNV4A
	 vR6MjzcPjwb89lJXcnetZ0V3rNm3kVxc8+wfcO4rTBI2HaRyd4d7qiaOAviXjwgUFULCI
	 0Ao8/h+K6n80Onvl9nk1eOKY3qJqcNk6zFNxVVjjl1u2eldPoXxjhRQTBR2A7KlAsLNOO
	 cXP+nIw+I/bcWKSfhVl/iP09fVdAy20l1KrKdKg7byfUWjvBm8j2e+Xkk+gt75qjELg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798539861;
	bh=2f7PPS/KlYWx2JuCS2mSf2WOqkfmUw7pzH4z4qrPDyg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eixqrpt1R0bxK6IH3WD/GYKxl0QYW90eyvGSp7efysgY18nZuT2CQWIxAIRQAODP1
	 omIiwXxaQLTmwx6m5hMMbneCShCDfP7V7Wh1YpqYG7qEjRR7h5z/cm9GsWPAlQALkb
	 EpiEy+Zd9u5916/1y3tq76jwloNdQSirWFLV2J7uAzAX6gmlarAPK8yUY5cw7bV6mu
	 lEm7O9UumbatI3lFWxRswcf1PsR3OA6SWLzWo4Th8yJ/AJApgbYIvdChNO1ssC0gAA
	 BoG+XxYTM2JNanVqOPxo/kKvXgbZ3GB/kAJOkebSOLS5F3Rx+YiIKyUsgS2C87uH7U
	 kHjCvFSndrOoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D4E260697;
	Tue, 29 Dec 2026 10:24:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6EFB49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:24:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BCFD080BAA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id APgW9FU5IzLQ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A407280B36
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A407280B36
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:24:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E33D2C17B7E;
 Tue, 29 Dec 2026 10:24:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 870FA60772;
 Tue, 29 Dec 2026 10:24:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1E3D311550051; Tue, 29 Dec 2026 11:24:13 +0100 (CET)
Date: Tue, 29 Dec 2026 11:24:13 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>
Message-ID: <azOJzJ6lcHnI87iC@windsurf>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-6-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151112.2421995-6-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 5/5] support/testing: add
 python-matplotlib runtime test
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:11:12PM +0100, Angelo Compagnucci wrote:

> +def test_agg():
> +    # The default backend, with no display
> +    matplotlib.use("Agg")
> +    fig = plot("/tmp/plot.png")
> +    assert type(fig.canvas).__name__ == "FigureCanvasAgg"
> +    plot("/tmp/plot.svg")
> +
> +
> +def test_qtagg():
> +    # Without DISPLAY, matplotlib takes the system for headless, and
> +    # refuses the Qt backend. With a QApplication running, it accepts it.

This comment is honestly quite confusing.

> +# gitlab-runner: 2xlarge
> +class TestPythonPy3MatplotlibQt6(TestPythonPackageBase):
> +    __test__ = True
> +    # The same configuration as the python-pyside6 test:
> +    # - Aarch64, to have more than 256 MB of memory;
> +    # - an ext4 root filesystem on a virtio disk, not a cpio initrd.
> +    #   The image is big, and this saves memory.
> +    config = \
> +        """
> +        BR2_aarch64=y
> +        BR2_TOOLCHAIN_EXTERNAL=y
> +        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
> +        BR2_LINUX_KERNEL=y
> +        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
> +        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.1.81"
> +        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
> +        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
> +        BR2_PACKAGE_MESA3D=y
> +        BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SOFTPIPE=y
> +        BR2_PACKAGE_MESA3D_OPENGL_EGL=y
> +        BR2_PACKAGE_MESA3D_OPENGL_ES=y
> +        BR2_PACKAGE_QT6=y
> +        BR2_PACKAGE_QT6BASE_DEFAULT_QPA="offscreen"
> +        BR2_PACKAGE_PYTHON3=y
> +        BR2_PACKAGE_PYTHON_MATPLOTLIB=y
> +        BR2_PACKAGE_PYTHON_MATPLOTLIB_QT=y
> +        BR2_TARGET_ROOTFS_EXT2=y
> +        BR2_TARGET_ROOTFS_EXT2_4=y
> +        BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
> +        # BR2_TARGET_ROOTFS_TAR is not set

I find it odd that a python-matplotlib test brings Qt6 into the
picture. Shouldn't this be split into two tests, one testing only
matplotlib itself, and another one the matplotlib/Qt combo?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
