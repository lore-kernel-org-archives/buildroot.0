Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AC8606A686
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WyA0Yua3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 031A380BD3;
	Tue, 29 Dec 2026 12:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXXdGMwDT4Ss; Tue, 29 Dec 2026 12:55:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2739180C55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548912;
	b=I3sERjMWcGy218DMdAqGWj2cRb2gbqQNccxPHBqOhmQCopMR7RHK9JWkvKVWlQbg6n3Y
	 TwKngOy0a+4ZMDRwMdMO2ggaJth6oMEU9ihdWtKshuxNlZUo8RweQJcdaCpIjVMcYNoKT
	 OXnwL7tp6TCEuCp2MfNF7fg8XNwevtKPN742qCiklAdmByPC7OXdHiyBQ5XE5ETFSYV5p
	 I41uXfF8zIs18nutJMuJuOVcNdfqr8xBElKw1qm6+cy68Wz8gdiqRyxIzyGedbKG5fAXI
	 /6/F6QGIyfCS/O+ShEJ4lToSoahq2RhnN/cyroatBVf4M1nsVH3e30bguRZjga+9yLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548912;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2JY79UQBBgOTfX1GV4wBuRQktjOBIbY+2xyK3JNNuQw=;
	b=XWSkxytbLtFULh7l+ov7VqGg6H1RMHMJhitmtWqOODfi7qxfIdFB4d7mi50fCSx/U9Gc
	 p8cVqvVz06S8Yr5WSaYxzvqYGE3n+isrI/u0nNQ0jX/ISE7r1S38FkeicFPePO9+YOlj6
	 JJWXb+JhqeZF9OX3Uex0fnRgyM6zHArfJLVBZywH3MUHpaGVj7oBREjBO6PJtjgI2gZb6
	 dgYS8B+aegO1UK/4FIDEp03bNDr4QPinhi/ZqokVLNILZFPv8n0kgXWg8wUNZG/iaWts0
	 8n92KZigxGPs0LrUWA9EBZQzg5/1T8ovF35KIvCQ49rY4QCsaWfjsxwBjbm9BZGTkzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548912;
	bh=2JY79UQBBgOTfX1GV4wBuRQktjOBIbY+2xyK3JNNuQw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WyA0Yua3XZy/peJjTEvr7raNiIAdFtGAsKTxv91Ky+8DEAwhvjC99G+7Wl/Xg5lxD
	 G446VNCjcFEXjCgLYyOByxknuvD09QU+LVgHf++wDXC/8afF+1W+OH5ckIde99SaoW
	 fZ6iq97L1a+h92b5ZjisL7olmadZHme+Uk3LOnTRZO3+DgUzvE5IGos0PMYybWMldi
	 Fd0pS+8VtYtGSsRFTj9JA13I7LEf266443QymXBYNT7OX8Rv5KpYK0im2iS7x7LlSF
	 Ladh7LFCeGkzKwqgvlSXg52KTX/N7i62MrY28wcvFTOxBSbq3Cr5+xwWic4tc8gph9
	 4zFmd7rCsQsCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2739180C55;
	Tue, 29 Dec 2026 12:55:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F362296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:55:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 50C19606F6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:55:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A4TxWi3h-_es for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 63D7E606E8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 63D7E606E8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:55:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 2C5731A1C8E;
 Tue, 29 Dec 2026 12:55:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EFAD860772;
 Tue, 29 Dec 2026 12:55:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 639831155006C; Tue, 29 Dec 2026 13:55:05 +0100 (CET)
Date: Tue, 29 Dec 2026 13:55:04 +0100
To: Mahammed Sadik Shaik <s-sadik@ti.com>
Cc: buildroot@buildroot.org, Bryan Brattlof <bb@ti.com>, 
 Bajjuri Praneeth <praneeth@ti.com>
Message-ID: <azOtTtQ14yNz5Zfr@windsurf>
References: <20260922084708.391207-1-s-sadik@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260922084708.391207-1-s-sadik@ti.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] boot/ti-k3-r5-loader: install all tiboot3
 variants to BINARIES_DIR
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Sep 22, 2026 at 02:17:08PM +0530, Mahammed Sadik Shaik via buildroot wrote:
> u-boot for k3 r5 core (ti-k3-r5-loader)
> install different target image (tiboot3*.bin) depending on the K3
> SoC boot ROM:
> 
> General Purpose devices (gp)
> High Security - Field Securable devices (hs-fs)
> High Security - Security Enforcing devices (hs)

BR2_TARGET_TI_K3_R5_LOADER_TIBOOT3_BIN already allows to chose which
tiboot3 binary should be installed, and this is even mentioned in its
help text:

	  The tiboot3 binary name must match with the TI K3 SoC boot
	  ROM:

	  - General Purpose devices (gp)
	  - High Security - Field Securable devices (hs-fs)
	  - High Security - Security Enforcing devices (hs)

Why would we want multiple of those images to be installed? Your
commit log explains what your change does (which we can already figure
out by reading the diff), but not *why* this change is needed/useful.

Could you provide more details on what you're trying to achieve?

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
