Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70307606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lA3SML3c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36504404F7;
	Mon, 28 Dec 2026 15:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZfjXkuP1XADu; Mon, 28 Dec 2026 15:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 61F55404C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798473550;
	b=PJr/Gs9Zj2klDoRIVKGBxfcnfz4R4Syclah+o3DbTXsf+kf5/DUEx28UbVtfSwblIRtr
	 jKI64FI6Am/qgvkF64vezCT5NEM10NanHWW006zspWC6cIx0lzO1HC6ugZr4fVk2cAp2Z
	 gdeH19c21cNlHUMFh+6WKDLlyup4PdRk7mbhKCWJ2gOdtLaRz55GAuR5KLrt5O0PcL47V
	 8q8AiLnXYf3pExknFPf0fUXcn6DvqMD6m+rSFh7itWhxcECraM+ZymPXUUghGHXlArybw
	 iXoUQGL6zn6WYMUXW91l2TSM9BZr+DhTAJODX+u5vs8VvYn2pFsd7LbXEYyWzXHjyLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4LQkn0H9av2q64/52KG72GgFBUEVej440hIliJXWLqU=;
	b=KerVmZsOMLEwml7bXNdG/0d316j9JTSCGKckdJjTS+abuG5USou0omjvM/TkCE4MZb7f
	 cLjdNtYJaV5VRUS01Zs7SnPtsYQ3Fg9DEbo3IL1D9fgHjyFasGJBvm1fJx69/Utra4W5j
	 TZBleSmUuzGlVIlNhfFE/lWLJIpw3PWT+DOReQAgcDv6GCpwfGdWO0iOM5YvjK/AD+AGT
	 fQnrjd3SUdbq5/uWFO8ZPcYRbrM8fDDWj3WMemCgiXsxU9WZP6EPNv3dRe5vbChOZzrJK
	 AQzOu2aVJon/ORvrtG6aKap/SfVVv8q6LsvNy8QmorlpD0wUcD1PeaIvzgjkIn5Pvxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798473550;
	bh=4LQkn0H9av2q64/52KG72GgFBUEVej440hIliJXWLqU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lA3SML3cHOEix9DgrieD+nZHWBgHauUOiaXs9JvZlUXqgjjWIMaiurCGeNgrVAdMI
	 IJZ/p4cpsyfwLm8wvKZEaIjtOlHouBcQ3lZ7FwjVJXvVz2ZbMleGd0lrbYBnvv08f+
	 Wz8oUzrLH89NYfZvgWxv+4YIxFdYVyXIZu5Aed+2MUoQIdeNclxi6g/fMQiPdvzocb
	 g4oPwLB4eISZPTvduZ5KBQTjF6wOvIPzrCyMkYmqO0TOFenqrenEKPxvOkFcC6Fa1a
	 y0FyCGuVLIRKsxfa9WMxCrt5fTBs73zjFSp+Li+Nji42tMM/Oy/r8SPpfHZj9cDNe+
	 XiXpXd0xsNFTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61F55404C8;
	Mon, 28 Dec 2026 15:59:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EAC2BA0F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:59:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DCC93404DC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSUwrNVzt1_D for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C7CF44047E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C7CF44047E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:59:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E1F001A1B7A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:59:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B5F1960776;
 Mon, 28 Dec 2026 15:59:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CE2DB1155006C; Mon, 28 Dec 2026 16:59:04 +0100 (CET)
Date: Mon, 28 Dec 2026 16:59:03 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azKHOdF5Gg2kuS0D@windsurf>
References: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/3] package/libtraceevent: update BTF patch,
 backport 2 fixes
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

On Thu, Dec 24, 2026 at 12:18:52AM +0100, Giulio Benetti wrote:

> Giulio Benetti (3):
>   package/libtraceevent: update BTF build fix to v5
>   package/libtraceevent: fix out-of-bounds write in
>     kbuffer_read_buffer()
>   package/libtraceevent: fix loading of BTF from kernels before 7.1

Series applied, thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
