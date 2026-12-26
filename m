Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ABD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C7OUngjB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF9FD40668;
	Sat, 26 Dec 2026 22:32:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74Gi5SIHRASS; Sat, 26 Dec 2026 22:32:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DBF6A40619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798324366;
	b=Llak5I7u1zr4k33WaRfLZtlJCfcvmjqiBFVlX5+nnAFPDl6zu4QWV9Qs00Yhz4/EsvLF
	 YExvUKbA9h/dhDAX3t1aSBVnUlxdX2eyLWY0nNYFAIrD0sxNrVELaoMBGdejxRWMEJ6hX
	 Jkw7Cj/O+pFWyAuLCnLpZKPPUg0G3EiS78kAxQVYnNG6ZOo6fracPQQqu04YocQe6TVTA
	 vuBiyb5YXufDsVVER1Mf5kP2reaJzK9dve6d07uC5tGmKtnfV95DBSa8LpdAVGSPz00tF
	 5v0wrUTz8oSFSn/3lYH1WAaJuxeDtQQBBu3ANgaQOBeShlsQH0Uf5yXLQnf3DFAAAaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798324366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=87PFwAAIkkUjq6632IXkrjW2a+iAMwFBRebTfXGG1jA=;
	b=tcqYP1cIkMUBlnX6T/jkritYn6iBDHoP2le6Ov1szvX48JGdMAvQFghZZCXg68Etx2np
	 ZOPWgQCP/B25URy2FGIE0RgrxpcqIBO8cd8C7oJb3IjIEclBrP2rQAje4UygUMHY1HV18
	 V+yIVMe8GhsHwY9vfC5w8vFyH1PDrvAtLUwwFgJT5h+Q8pOEvDisdxvbu8gy/GsxzPCKd
	 O/bMIeSx1/T4QI0mEx4Fiolpe7RyTG9yflYJBKKYGaKi2zsuaXGVdeZInlKZ3kI+oGeIp
	 +tFija/nhRp/mvH6zFqZlrgFTUOe61Da+e17e20H5s5iY85JOR2yWIOfrkfN+yPT2IQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798324365;
	bh=87PFwAAIkkUjq6632IXkrjW2a+iAMwFBRebTfXGG1jA=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=C7OUngjBrmIdyA1gIUOgcRPcnE63pWISq3OUrr1pi0DkXLN3+AS6q6Udtb4IyFHL1
	 JcULuTVqYJNFYsKDHfo7NSYjrRqkL8TQFsuFM3oXTTCc8Ei8osMWyh1lC4UeL6YFEm
	 y8Sg+U4W1K/GtilJ00V9kH2nP/faYKYNXzRT97ZKyFZMxJzbEaIiaHC/cnEqhh0EZ9
	 z3Qr25Ha+H1LyyB0NHYpjC1f7dXz64Kc/yz7nYUWG0nLUamt7hO5EOuq29CA1XDHpr
	 PmBWs83aJQNhKAqYvTZVeKEIknPXduM8PBXnJJ0AaIw1djc4eZ472uhq+n7Rx4zihK
	 WHMy+l9hfn0mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBF6A40619;
	Sat, 26 Dec 2026 22:32:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B1E3C43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A3E4840619
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2JysAKMyjNGD for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:32:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 95A5F405FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 95A5F405FB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:32:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9E398C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:32:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B1B97608A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:32:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B903411550051
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:32:39 +0100 (CET)
Date: Sat, 26 Dec 2026 23:32:01 +0100
To: buildroot@buildroot.org
Message-ID: <azBAG1_QoSGXdr79@windsurf>
References: <ayZ41GnkmDGpDtBG@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayZ41GnkmDGpDtBG@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/x11r7/xserver_xorg-server: fix
 runtime problem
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 01:30:12PM +0100, Waldemar Brodkorb via buildroot wrote:

> diff --git a/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch b/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch
> new file mode 100644
> index 0000000000..df25d73f92
> --- /dev/null
> +++ b/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch
> @@ -0,0 +1,30 @@
> +From fb22307f7e28127bae19e7e394c7f3784bb8dd97 Mon Sep 17 00:00:00 2001
> +From: Waldemar Brodkorb <wbx@openadk.org>
> +Date: Sun, 21 Sep 2025 20:49:56 +0200
> +Subject: [PATCH] modesetting driver needs GBM_LIBS
> +
> +When libgbm.so is around the modesetting driver needs to link against
> +the library. Otherwise you get an undefined symbol.
> +
> +Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
> +Upstream: https://gitlab.freedesktop.org/xorg/xserver/-/issues/1378

I'm a bit uneasy on this one because this issue exists since 2022, and
nothing was done by upstream. They don't seem to believe there is a
problem. Did you review the upstream discussion carefully? Did you try
to revive it, perhaps by providing a better evidence that there is a
problem, like a reproducer with Buildroot+Qemu, or something along
those lines?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
