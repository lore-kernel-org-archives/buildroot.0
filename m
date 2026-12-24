Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BB5606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rdKFbHt4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97153605E3;
	Thu, 24 Dec 2026 14:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dYsIxx-sFEpU; Thu, 24 Dec 2026 14:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B027760627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124309;
	b=K60bvanT4oxJvyWOdU7KAzAGhwnCz0DENiQ8OJvWuMXeuBLv1EX5JVWQ5CZ5sHY0DRnG
	 bWFMS1qeZZHn22bLmNNAZZZrQfEb+rdCSoA9toVNB13hhZFl+aZptQ+w0+TEl+eIO1Mo8
	 NlIExZom4WLuW9FbdlvIYDp9ty92UbFhxPy4A8inM/4wmeLSGB8PuEvE1n8MkeIiX7uG+
	 Z/tV13pZJ8PfCy/BaDGKRetYCd1VW5fyNlXaB5GohinPMgnjwgjsQCKHE8r9rovznM2Q7
	 4jxSB1ra8CUkWJLiBiGCIWkGLmOLV/48+FuFNq7XZvMGqrapV2RMcKq+Nb9+e61roMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BoyynDclXmzFBkiLgYrjz1TOMlYaOyoTdsmM+MQJ0mI=;
	b=daa3dbS88WvGqrrj8G237qGGPHEWYiiftmAZ4ltZUA6ow17+vhP0TD/TYX26BcJbMLvk
	 wsoGYsXYf88cvUqVuzg52xRDyFn3s+1H5GO7NdPy6ccyAy5/p/EvSi/flOcpxqjcWUFx5
	 vHSBcRNqTCcUIo8y44A0RuLj9RuM7jod1no/1vsifXgMakHmcnB4CLqFf/2uRMZPNmsIT
	 ESPLoD9CripZTbn4ch8q2n1XkFr2HesAwNbU7Y1gXg6r+LUL/1rbvQ2pccx5C3iiJqQvc
	 KIDZgYiNBB522ZhCe8M4W5d6bEHIVhYUFgGzRtuwCrW3l8advql7J7seeN6L0SGk2nA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124309;
	bh=BoyynDclXmzFBkiLgYrjz1TOMlYaOyoTdsmM+MQJ0mI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rdKFbHt4ofBi9dWS9c7yStBr6QqUndCfe76ctazvhNIwSBbsuLbTlvSthju/qVl+7
	 yvZumDD67cZ/yPF/TOA3qAPUPHL4AM0QGnIoBHUwhAVNuYn/Jupf82CV8A5XLthrfh
	 dnVqlsKPkt67BBvaWcPoH1PK9Muh1v2w8FDpsvfev6EAalQag2t5ZwT/na5P8B9Mqp
	 qbTmQezGzNlWZ328tu0XBqH7M+ATERTAyxR8dnbSrbk3KnwHqLfD0HKVFx4eULyFZR
	 z1Yv9/7qn7htcuXgGaVmgCa8VJQNUA8LhsDwZFsz+Qld72RJ7dDupnfE+B4R5JN+hd
	 WG8Bbm1E3egQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B027760627;
	Thu, 24 Dec 2026 14:58:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EEED2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:58:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 04DD160627
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R2gBGqNnDXGc for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1B37D605E3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B37D605E3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:58:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7D0EF4E41918
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:58:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3423E5FB45;
 Thu, 24 Dec 2026 14:58:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 72348102F1ED1; Thu, 24 Dec 2026 15:58:23 +0100 (CET)
Date: Thu, 24 Dec 2026 15:58:22 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Arnout Vandecappelle <arnout@rnout.be>, 
 Gary Bisson <bisson.gary@gmail.com>, Refik Tuzakli <tuzakli.refik@gmail.com>
Message-ID: <ay0zCx9Nlrz7Ch92@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/9] package/freescale-imx/imx-lib: fix
 build with GCC 15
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

On Wed, Dec 23, 2026 at 12:17:02PM +0100, Giulio Benetti wrote:
> C23 makes bool a keyword, so the typedefs in the HDMI CEC and IPU
> headers fail to compile. Backport both the upstream fix and its
> follow-up to keep bool available with older compilers.
> 
> Fixes:
> https://autobuild.buildroot.org/results/50f8780b6b2a9fc4b00951e8466a80532f947cec
> 
> Fixes: 75891397abe6 ("package/gcc: add support for GCC 15.x")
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
