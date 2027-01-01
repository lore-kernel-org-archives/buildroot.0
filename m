Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6FC606A683
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UAV6j10b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E86A280C27;
	Fri,  1 Jan 2027 17:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Qm2FQ3pVVUJ; Fri,  1 Jan 2027 17:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3B66780C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826323;
	b=jKPe72zjN5qsWmVk16bkVBhd3S6CoDsPXNsMzTWCXP1lbKwTkad4gTXUpd7SXkd2uwmz
	 Ke9FI05pCS3qVYEv4X8+nSv/PQTiAyMxK0gZWiWFnZFB6Mxc+sfiwuPzMhwANmTJusO/i
	 fn6x4zhiKhZInGu9hgfAXHlRGjT8d+ItEjyadC9Ap3gAj18lwKwYz+/KBRciVXDs7EXtk
	 oeFqgEZ/cKc8a8mfwPpzBdluMmi/4KfjzKSZ3nS6hoZ0EkAIgqclvHcp3oSswiwh3beii
	 Udsgfue/AGzlwH8PQ/szrdknQ9lgVgHXbGvCtGcywUyw917hH/N/YjK4FkUS3W14WaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lxxySR/Bn14PdKk9g4eblZRSVISyotlr+M9/ueldUCY=;
	b=lTY8nl2IKHCvlQGs8UjNnce2nVFL3tie3Zl6DTT6fmkTNjdxfkRMnPrMJpKv2K/9Xbae
	 6Ixtzs/AhGVdSlqldyJgN1yvZCMlCrIPNxtFUA6yjzGtLblNM8FxhbYg29WrTf5MOXreH
	 PPHv14tssSDlYW+WnthUKGkQG9eRmbqG1dfLhz/2tecM8As3DS+W/lGitpjf7feFI3pyD
	 oiFbcICJhfsKFfsAVOMcu0uaQzfSY8/TV64sqjibt8E2WVB1DEiPH5KdGNU8XguOGh9uR
	 yaMr+q9mUxdScwFn/dsEkIXrySbxTLbpkDrdxlP0uXbPh+10rQVl0ek6sWCRQOsGa8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826323;
	bh=lxxySR/Bn14PdKk9g4eblZRSVISyotlr+M9/ueldUCY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UAV6j10bY7hvOgJ/QzwoobsXfKVlUfZi/e0Vv+l3HKxc2eV/gor3GjORVwIlpXXho
	 GkVQDnvjgpV6DXBRFXUciN2WZWzDd6BRGmqZ2qGhOxbzZHVDGdJb19qYVvdCOmxp8I
	 0Lu1G2Hguc5OTE4X9q7IaoZC86DkaUNYLi274dAzbwA/fM9L+BsgRmySCHnRDpzHdG
	 vNNXJpKDcvdKCJc+bwac+OAQpF6B85zqOGu3f8WM0N+j13gcgA8az0z3sbkI0Bh2zQ
	 E8+0pBZdjguH+jhXsRBlYrvRmbtdT7atkZ85TnETD1ioDZPXZp1YMQkMaK7PmBPmMF
	 sAV/dWve55PRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B66780C0B;
	Fri,  1 Jan 2027 17:58:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DB84106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F73980C0B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id riqgGCXzd_SS for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4CA2980BB8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4CA2980BB8
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 47CD81A03C9;
 Fri,  1 Jan 2027 17:58:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 16AB7608D0;
 Fri,  1 Jan 2027 17:58:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2298411550051; Fri, 01 Jan 2027 18:58:36 +0100 (CET)
Date: Fri, 1 Jan 2027 18:58:36 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Message-ID: <azfpSeoeHcP4ijXM@windsurf>
References: <20270101103923.1939604-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101103923.1939604-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-pyside6: make QtGui optional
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

On Fri, Jan 01, 2027 at 11:39:23AM +0100, Angelo Compagnucci wrote:
> PySide6 looks for QtGui in every build, even when only the QtCore
> bindings are built. Because of this, the package always selected QtGui.
> A system without a display had to build and install it for nothing.
> 
> Add a patch that looks for QtGui only when its bindings
> are built. Build the QtGui bindings only when
> BR2_PACKAGE_QT6BASE_GUI is enabled.
> 
> The QtSql and QtTest bindings need QtWidgets, and QtWidgets needs QtGui.
> Select QtGui for these two.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
