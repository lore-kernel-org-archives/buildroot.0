Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F7D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bBltnmro
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A778A80DA2;
	Fri, 25 Dec 2026 17:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Om9hf98QZ5A; Fri, 25 Dec 2026 17:54:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D8A19809CE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798221269;
	b=K7fr4zM4ZcEEWQV/Od+WEDoX0b6XsuO04robTo/M9sVQBjIPEMnnsAmGw9fVZf2dE4DO
	 VrhV0WXOkGyzPm0kKatOfJHHaXSeSZOh50D7+iKB2iQZ7h6/p0kqZQBA3XJ+WyIQvw6Hy
	 kGuraHCa6TXnq3wIRIgfKzRcOfT1/v/7uB91X4EXRw3mLdBxgwj1+EWWhX3WXzyWXhGu7
	 VdeW6KUL2lj5MNL3VEz/epJNaGJnxEXrHw4yFgBp41OIYYcYoI7Xs+g54YgFABb16zix8
	 wiT7d1wMloSBrUQAMEjYLP5nTlfa2s2CR64zrVMeCBrr+sTa9e9AdvLxoyClPWmYNbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798221269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7JhG619skuGl538rzL62bptDsKQ2nBKfP0arorajCRk=;
	b=R++j+kO/IybUDwS/cUBDZnbUkTCXMEs3ocN2I1tOZqVkdvY8uXwyV6hTiX50+x3LlUXy
	 P8dsK0UWfL7c6Bj39pzLTsvh3olRYLjLxroG24TMe0tZU/4idP3slOTod+iGQZCQ/2xNX
	 l3xllHSjK+DwBag/4xjsiOZ0rynx3xOG96cPCzR4q5r4EKuPRz7KJpSGxrCZMKZpkkwA1
	 Q1R1C3ZQXrZ7vIqd2rHh+NhPnQXxi5QpyapmMfLM+hhRqqvEPR+v8ceb3NnEeZygHrxNZ
	 SkpPBaaXULfSBHGTWJ/31Ia7Dq8uOQjLDr2k/T6fi+S5mR/mrmhdUYrjox+8XZIUyyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798221268;
	bh=7JhG619skuGl538rzL62bptDsKQ2nBKfP0arorajCRk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bBltnmroMN3qBDaYkZ2rj/+nWH5P1Q1lqV26tDVnMxowMaQb8VYLPg76OsmHYcMOu
	 h/XNTKK9u+NpGKnUDUz5qkctBULWVFnpi3py4rHTnexmikOzgM7gB11OoVPXfmVRiF
	 zrLyyW6bwCBVrtyIF1+iy+Jvapc0LmE4VCp6ecQSQWzhMsS4iZ8LdbJEHYttmB0ef+
	 EPL/ghbE4PQEqZ2AXH6fiWxC4IhY+BQJHHOZI1GX96iXaFM3PdOtRyZpS0Calb4Ohv
	 1KBqkOPGwht/KsGgldO5lI/NukmLOeGQZYxAf1DRpRdtBG+97OEaqmje4PsWg235QA
	 BjAdD2nyn+6OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D8A19809CE;
	Fri, 25 Dec 2026 17:54:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 87EAD6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:54:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 798FF6067E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:54:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Nf0Qkp94_mu for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:54:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 334D560659
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 334D560659
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:54:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D285C1A1B42
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:54:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9A105602EC;
 Fri, 25 Dec 2026 17:54:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6117F1155006C; Fri, 25 Dec 2026 18:54:19 +0100 (CET)
Date: Fri, 25 Dec 2026 18:54:19 +0100
To: =?utf-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 vfazio@xes-inc.com
Message-ID: <ay6txlywuYNRwfg2@windsurf>
References: <20261005154047.413898-2-raphael.melotte@mind.be>
 <20261028161447.330533-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261028161447.330533-1-raphael.melotte@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/2] package/python-pipcl: new host
 package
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 28, 2026 at 05:14:42PM +0100, Rapha=EBl M=E9lotte via buildroot=
 wrote:
> pipcl used to be bundled in python-pymupdf, but is now available as a
> separate package.
> =

> Signed-off-by: Rapha=EBl M=E9lotte <raphael.melotte@mind.be>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
