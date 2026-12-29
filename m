Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2440606A68A
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 20:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JJBmjkxM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 776E2606A2;
	Tue, 29 Dec 2026 20:55:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AjbhJCE7LF6q; Tue, 29 Dec 2026 20:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 75A4A6068D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798577713;
	b=kUM/Av3Cn92DKpJ1WuG5oFiVS7JlxOKwJrASgq7MPkln/1jdh+OVq+s+xvR2oUBcpxFU
	 cLuM+IfR5ChtfkIeDIAi0fkxK4CRiEXQt95qcOq0s+uTG3K/Xeqg4wWUnUVbK+6fgGEcW
	 aXM3AMVsJcm6UD8FQyL/if+1mZodgSX8rWAgV67s3eqLntIj6remef06UwFSsfOj4b92d
	 3tCzG+AbSX2cANEC/GB3U3xdrWMC+gWcSv6ur5zU2Tqsc2XEuT8xvCqmvIQhlwjrwoOwY
	 dm5ncA+WDxQSPMwwEKGGKt4BNqya52M23W1iLtz1B/vHBZym9kqVvwKa/QhgXfrAiuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798577713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ve2X02SX7dHiyXSUR3DXwW3vcQIOaNMAT/EoZhU11xw=;
	b=SBIkuRUTpOvLQoT+ggmvvVHEkxTXC0LNghIsrZ+fn0vsY9yylgl7rrsYbTz0+N03+Kb3
	 MW6LVF8NqRpCZRwOixFUPWKxzFJlnCA8gxYxenaPSwt2JjPji3/7sBFVBGfdfop9rDTTd
	 N6YooQS0iixD3d/5wiNXMqeB5wzHYP2papLKDb+ZxNfxfJmByDCWY7gUTqWxtFvPoZr+z
	 XEc6rznslzZ6AuHEPnHaoLXitQ/JaDLPCsFf2LYbEcWFFZxpaEyuv4/KMb/q1pzZjehkC
	 VwYXWubCNIflZgc7czZK+DSwEg6LoWjv355uGdQUSGkZ3P4rzGxxrm0jcpQ90qZrgjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798577713;
	bh=Ve2X02SX7dHiyXSUR3DXwW3vcQIOaNMAT/EoZhU11xw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JJBmjkxMvbhkiAXi98TCFCAonwvsbbJyvi9qAWZCGMsk/XheuBMTIqPDnCSlqO20Q
	 z2fRikcnp/7LmOck/MzufUOYRFTnzYrqH9rohR+bs4Q/PmYCF/qwfHNhe/3JnFHvE/
	 /QWp+2oyN0o6dgXwcujAK8b9PVAaVWzmYNaWiRwBpkciUjYHgtIxhOk43sk6fbKPgV
	 gEACvbk68xlKXoPpBnKwobyW/wLmjcd+RpD64QpoAgJTSfHflOao0UjoUDl2g6xcdp
	 h3D5i8kZYXlb2+sbpbOhKRTgLF7HXFJt8HyLz9CSD2lMIxnCfeKbkClm31xeGGBRuH
	 kLoSbGjZlKemw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75A4A6068D;
	Tue, 29 Dec 2026 20:55:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C14C43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:55:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51FF3808C5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NNP4GxRDmlc for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 20:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 55D30808C1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 55D30808C1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:55:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7DA73C1BDDE;
 Tue, 29 Dec 2026 20:55:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 312C1604CB;
 Tue, 29 Dec 2026 20:55:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B9C1C11550051; Tue, 29 Dec 2026 21:54:58 +0100 (CET)
Date: Tue, 29 Dec 2026 21:54:58 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQeHslJX8UgkFl1@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-3-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-3-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 03/11] package/fluent-bit: bump to
 version 5.2.0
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

On Sat, Dec 05, 2026 at 03:03:01PM +0100, Thomas Devoogdt wrote:
> Release announcement:
> https://fluentbit.io/announcements/v5.2.0/
> 
> Drop the Ripser compatibility patch, which is included upstream.
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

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
