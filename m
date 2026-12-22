Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18063606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d3H+um8e
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D997B80BCE;
	Tue, 22 Dec 2026 22:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M_l078-VSPXC; Tue, 22 Dec 2026 22:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1107E80A49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797979064;
	b=bKmsVCai22aN9fCQjyjThgY7lUmYDjjVjDj3AkXesxf7H9Q7TEA0GKhTPrEbESUTIEk7
	 92D7QNpzWxCG9AMCAiefDuW69Hds9wGI/SzMUtmkoEsnRlF5g3LvUiClZbCpTF012HPoj
	 r6smIS7yWtCOSBJxiJsPrw0uq28kmPIexyJ22h29r88/+Xalu105HRA2Wy7OJWs4+NSKM
	 C4nKOtcEoIwkVq/kfDnl+lY3Gl9zWia/9AW3+EBteBEGwSwYFoe4DuKKUgYAq1OLh0TGt
	 wXWYDfsvJhgm8B5r99R9F7LwAJI8hESPIgnDXshRNHduzvaJ5sApL6IB91vGWIkkTIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797979064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FAFrVmsAy+NGn598PQGP9dCilp7p/MyRWKR0yyZZ+dM=;
	b=jwm9Rd4W2sD+f52U9Gxqn40ZP7Wpr9LDg5S6N8R/O+iABzcXQQQjSKecZ4ktYEml3tj6
	 J1hst1rg09rCusSjiSLvGyM3CnTn/ZROLcBfyedkCvhsnPkNjJdNjHx4o4pVMSYDyhoy0
	 42P5KS2tIHf3kRb5HF5xyPkBQwLJ2IEUYazueg0snMKy+U+zAbaYB0mA81eM16Vwna28r
	 vz27ZQ13NuPvwyUOcb9V1sHbOCEyhKUpdAA5NpaZFDU/7jvJK7UZ2GvvNop6H4aVLI4me
	 HvmPhAYwgPpEI0uRmcd/J7oJn6s7/DNdLVDauCgdjfGHjHYz/lakSACtP99AVLnvOlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797979064;
	bh=FAFrVmsAy+NGn598PQGP9dCilp7p/MyRWKR0yyZZ+dM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=d3H+um8e3w10m3UCQqfWSlZxckAGLaKVCHH54bPSF3fsk0P9epX+Fr0eWBEMXgf4c
	 4YuFcyWzm3+MkZ3/94a0ZyqaCN2E/YqeFHx90MXcGGSmjIKn2N4kCqIsctMjCAkZAy
	 S995D2algo4xRzGgfKNebwYgzYjlAQEE727euFYiC7K+RyTmHvJ2E0ZiDfNFKSPBk1
	 sGFjKEkI0JX6ro+eK93ZFhcnsKV//wiNd63ejy2zWJmta9JhwBBLU3nP8dhGrwD4QH
	 yde4+Ag5P6UxOi/1yxBLZD7Wr/lDlWNMDMURGQkOqvQG81+wtTpCnDJe/Hsqc3bqf2
	 UISAeQKUPiELw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1107E80A49;
	Tue, 22 Dec 2026 22:37:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9FA375
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:37:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAF8180A49
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:37:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j-27PVx5B9N8 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:37:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC633809C2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC633809C2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:37:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6E4FB4E419EE;
 Tue, 22 Dec 2026 22:37:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 33FB3602E5;
 Tue, 22 Dec 2026 22:37:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 38D7F103C0F83; Tue, 22 Dec 2026 23:37:32 +0100 (CET)
Date: Tue, 22 Dec 2026 23:37:31 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayr7Ue3dwhsrZnNU@windsurf>
References: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/4] package/{libnvme,
 nvme}: bump to 1.17/2.17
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

On Fri, Dec 18, 2026 at 09:48:20PM +0100, Giulio Benetti wrote:

> Giulio Benetti (4):
>   package/libnvme: bump to version 1.17
>   package/nvme: bump to version 2.17
>   DEVELOPERS: add Giulio Benetti for package/nvme
>   package/nvme: fix license to GPL-2.0-only

Series applied, but I've brought PATCH 4/4 at the beginning of the
series, as it's a fix (fixes should always come before version
bumps). Also, I've done a bit of research to extend the commit message
for PATCH 4/4 to indicate which Buildroot commit probably introduced
the issue, so that our LTS maintainers have some information. For all
fixes, make sure to always indicate the commit that introduced the
regression.

Thanks,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
