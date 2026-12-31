Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37784606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Es0nDGnS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RyrLiBD3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09B3F6071B;
	Thu, 31 Dec 2026 16:04:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id koI-I7b9ygqq; Thu, 31 Dec 2026 16:04:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B1D2A606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733068;
	b=mEbFgMIC/fyRRt5MwdDqUTqclAcqnfhML1w5TcU2A6pZ33fT811lGJ/3C7ouf9Xea61y
	 lVZuEiqyhgSiytJjOSoMsqzuFOTbHS6F6NKzhNzASulqjaCospbyjZaWe9FAUgxgerOi4
	 nkTsIZhEdaezsANbDI7SnBgG1glp4J4eRwUEUE/RhyYLQJmTVRzjHxohaFR/meUY/ym0/
	 VQICUGySrICkn3En2N+GkZZ4h5J2HUW6Yg7QKb4syicwMIUAfkZMMe5a2IH/yWaTj0DYj
	 nBq3abcYpUs4Hb3KM2s9niRcMhPMBROT8uZYbsmkpt5xPOoqKsIwEZWoPWvRxluc54w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:In-Reply-To:References:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5mDedUVRj8ZffZduqnBpkrIxNcfqIBMmvGhsBZrakv8=;
	b=jc8eG4P4nCqOHx94/InEcir50qZbivAGwAaMKTRCZwhGFE1M6vTa+O6vU0WAkFQcdCyP
	 6/1xg23rtGz0MkROvJzpufAE2xJ6rDuXdkZenQUsXkRReB/afRYcsCrIEPvA2/ustxcaR
	 VCiY6p1QXaX6BZUEX6MbpDOv3VYDAeO4yVrursqtLW8shn1gyCTl5YjmAJYpJoNeyISqr
	 F+U2URFWsshlFfe63SARvIJXwmVbEybBL5Ns8Y3251OmEA0MCBfujzt3zXAgZRHPxx/QS
	 pt0hbROgQGRekUj6LPcJixEjbKHC0li6E5o2jgdZR9GHe3tngYECBprEhZlLnyCioeg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798733068;
	bh=5mDedUVRj8ZffZduqnBpkrIxNcfqIBMmvGhsBZrakv8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Es0nDGnSy3P0aHyxbHQzN63dubA88tEUnifE7dO7iI2QVnnRM0GlVaILw5I83dIdJ
	 O6rbCE7VmInsOpICRItR6ybJ6qI1Dz8cgei1bjtT021G5xxJ1PzTl0PWQl5LZd9hkq
	 cvl+YHCejvv3juD3HzLzYR8Won+g6BMocrtoUvSnCM9vvi5LiS6UxMOGg65W6ZSE1q
	 JsZ/P1m+ziKznLcLLZiOad/3GgeJdHvE0hutEKQG70Ql9xQ0whpZRLcy3rERFDBoMC
	 ZBFzmgw3fGUKwx/4NFIRZjyyj1yFM5cQpp7hM4Eyo9/zTyZgCpAXE+F4/YXB7E4xWO
	 zXhjvL4enEdDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1D2A606EC;
	Thu, 31 Dec 2026 16:04:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 636C443
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:04:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 54D4780BA4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:04:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FGRN3CgNGF9c for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:04:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D507480B95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=RyrLiBD3
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D507480B95
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:04:25 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIdbx05e6LOpzjIdbxPlLs; Thu, 31 Dec 2026 17:04:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798733063; bh=lS88RksVBsvALfHx9MIMdC32PjntBL98jKDDTkTixX0=;
 h=Date:From:To:Subject:Content-Type:MIME-Version;
 b=RyrLiBD3/iq8F1IQe2boHgcA0mtpjU+Ej+J2zdZM1lqyHxzn02jDkYozDe4XiPUHD
 bywFaZ5EvnQaZow1nH/wlwKqIYbf5enYVpjXrsmH4WKDRR2JwkzE+lTKzzzA3CjGwP
 XzUIKOzoEIS158m/DP85yl71Ni9vyE4ox1RCXPuIzCyKWK+7igwCOINKGMPmhcZbLA
 iuKRemLB29B1L6W4CKHUDCAODQb0NoAxMbcphwENc1tt6s7+8aq3tRSyC1A1HSkqOE
 G26Vhfp7HwFjyw88vUMYQSB93mOEnNppTRG3fVsdJCKKImJBdqc+MFiViJOHDHjpnx
 J5/iCBVP//RIg==
Date: Thu, 31 Dec 2026 17:04:22 +0100
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
In-Reply-To: <ay5-X9CTXqlQ6kYZ@windsurf>
References: <1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com>
 <ay5-X9CTXqlQ6kYZ@windsurf>
Message-ID: <179873306299.789794.3410892188230948987@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN38qgxvXbUugoZv5UlxVqFU31+dHLLjSNieWfDqN+8GYL6aotNtFkWnb6cOMIzOXPL2QI+ey9va0Oa4nTlpV1X6BfS2vUTdWNgYZz4YL+MavMxrs09l
 83/4YXSpqQxnRMeQtAKW7UsuzaL79iKERTRmhmuwd0RTtMC7w2l/4SjhvjBE4MuXulUWB1j9wDif13VXKjn6kKSOppBlWv3ZrXB9pBWUHxIllnMR4tJ8wTmY
 NvlzB0g4uTpNY1FRb5yXXMBtKnl0xrgVSpkhwzccG7+zfBHr3+9P4EKYRYDc1ZE0sNxldQQw9dumx9+C2d8pWQ==
Subject: Re: [Buildroot] [PATCH]
 toolchain/toolchain-external/toolchain-external-bootlin: remove gdb
 dependencies from staging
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> I would rather fix the root of the problem and rebuild the toolchains.

I've tested the six aarch64 toolchains from test-2026.11 (glibc, musl
and uclibc, stable and bleeding-edge), and they fix the problem.

ncurses and readline are no longer in the sysroot, and gdbserver is
still there. With each of them I built util-linux (with cfdisk) and
python3 with curses and readline, using per-package directories and
without my patch, and all six builds pass. The same configuration fails
with the four glibc and musl 2026.08-1 toolchains, because of the
non-wide curses.h. I only built them, I haven't run anything on a
target.

So my patch is not needed once Buildroot uses the new toolchains, and
you can drop it.

Thanks for rebuilding them!

Best regards
-- 
Giulio Benetti
CEO&CTO@Benetti Engineering sas
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
