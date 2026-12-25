Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F055606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RAAmYB2z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D70AB6064E;
	Fri, 25 Dec 2026 14:03:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ulDjSJuOARFD; Fri, 25 Dec 2026 14:03:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F358960631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207408;
	b=M5f7NrFTbFMvnvaJKs/83zbrw+qxlnJejZGpy4TeHn1j02tnyhB8qrQa+i5xpMD1D5U1
	 PPrbOOPoEytmtTjiOlrBJXmsF4aNhieTYjllI9EnmLkKvi5PpYcwlU6JPsobpvJ3xplid
	 hAvMWyTwr+Pcpald24vMdCXVLcXanhONB+4pUQG4OBeqtNJMV887XNKK4PPmvEA8zN2J6
	 xfzGGmheQQJKLACYkSPmWl05SKcHJqEYPCmn1c7gOVJS8BeVobNJQMrR8A9QUkyl4e1UN
	 QZa5bFGVOGy8bnUu1pm5jbWYLG8N0K43U6MCVEsFHMp9KUSP/ANH0nEOs7Pv/4bvk5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/SKY5/WUoo1xn3lIYOOFUEhtLZ9uBlXHBYUqrjZfvzs=;
	b=Avzy0acDbIOXe2XhRuNr/0YI4pmyBfbdIgwNtoAqMx0yoh1F2sBByb1BWlP/q0eEidYw
	 OHFM8mNwkA4MKCcQBFcC8iT9FRWpIYnjf5V6UklO2AMlwdWy5ARjJ+0FQ7Yde6LsNWDHM
	 d4PUujZL9Wcraj1RYTyNpi3gASZiwPsd6Qgmlt4WM7WadBVJMKBcfra0zbKRkMxcvWqY4
	 gJS/4GoovDPAsSHVMrCdbfQ+qF02FXxfNTbJZWQK3Qks0mp8pONrJDCPoSMzA5qYGPlMY
	 VCR1vo6i9mvlDiKeviPbvtNrnUnzWiJpkd/KzeQ8+rRiDyHyD2nJlfeDLAe8qARKppg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207408;
	bh=/SKY5/WUoo1xn3lIYOOFUEhtLZ9uBlXHBYUqrjZfvzs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RAAmYB2z2Hx4CQXe3b5J6FuQPJn5fs5JTZYiDpM7VTZkGfgJtanLVtrOryCjQZrT+
	 47AiFDllsMESEuzJXYbk9HCEww22xTbS+AeMHtloRNzUi2rfnqZ+yeiFvCc82GRhK1
	 UKtLoZNq/bTxjsupUsBI1R3NmtU4xHhkzlbVNPTUqj8e7QYd7Ry+3aZxihE0yotzla
	 pSL7tcDtyBueFPGO0hBOApDYLppWm3IFRYyur7UcjUXMNz+wojRl8Ijg1/DHP5qj0A
	 aYCPIKhxoivaWkPlU/XmD1pcqb4wg+DYgt38LB3qehEHHeRFwr+CkOLT4Ds9BLUWeV
	 jY9wcr8fbUR2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F358960631;
	Fri, 25 Dec 2026 14:03:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9CB1266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:03:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8FEBB400FB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VYR7wC6oUbj0 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 92794400E0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92794400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:03:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5ED191A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:03:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 22A56602EC;
 Fri, 25 Dec 2026 14:03:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B589D11550051; Fri, 25 Dec 2026 15:03:21 +0100 (CET)
Date: Fri, 25 Dec 2026 15:03:20 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: chakrabortyshubham66@gmail.com, buildroot@buildroot.org
Message-ID: <ay53VlELmsDaYdUK@windsurf>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
 <179796467284.2252777.15067427184367798632@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179796467284.2252777.15067427184367798632@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/libnetfilter_conntrack: bump
 to version 1.1.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:39:29PM +0100, Giulio Benetti wrote:
> Hi Shubham,
> 
> > Removed 0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch since
> > it was already merged upstream:
> > https://git.netfilter.org/libnetfilter_conntrack/commit/?id=21ee35dde73aec5eba35290587d479218c6dd824
> 
> I checked the 1.1.1 tarball. The netinet/in.h include has moved from
> internal/internal.h to internal/proto.h, before linux/icmp.h, so we
> can drop the local patch.
> 
> I built libnetfilter_conntrack and ulogd with both the Bootlin ARMv7
> glibc and x86-64 musl toolchains. The staged pkg-config file reports
> 1.1.1 in both builds. I also built conntrack-tools on x86-64 musl.
> 
> Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

One thing was missed in this review: the .checkpackageignore file
should have been updated, as a patch was dropped, and this patch had
an entry in .checkpackageignore. (Running check-package catches that I
believe).

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
