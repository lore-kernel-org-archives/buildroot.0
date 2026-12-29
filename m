Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BA9606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pmc1NfTf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07698605DA;
	Tue, 29 Dec 2026 22:28:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e0IfvUeQwZbx; Tue, 29 Dec 2026 22:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 316FB6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583300;
	b=qSXz0BXrPDNPrGSIJdJ6XOp6xtsI48DKJMy4vrNK7rgFJQ3xjdmcZp0ZVQRYyeuvFkbj
	 dB8qj64LXKT+KID5HEbTP27HCysupZhiaPrsMEvWiJ11+WARFMFCaveAfmA703YnStqwU
	 DJZA83jj34CHKXl/1x/TPoWf/pKedFIqxMTTXEJEJkRACeobQ711bjdF8Rky48SheYxcu
	 xGZtFcCq1eXGWaVU6B8HscUuT/NO+s+YmoL+bmfJobzD1CDLMSPZ14IExice5i7keWQkJ
	 IJPBDKewJJSOTv2sqgPXnEx7/zjZ9jw2mdOmbTGaEywvTDIvm2ShsZO2C+SYKrvwtVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4FxcR8yWIC7j+gstDrZ3wplz9aJYZimxZrCj4EAZATs=;
	b=g/CdlPvu+DSSR7nDOOOGnd8c5r/tTcA1Yc0Gnf2zgfuATEBiNlK9TAqi5MnrcPlqOkKO
	 tFgE+fMGATEqsVBty6OjCWEfSZowidKPa8rLdA+O+uMADznOXbn/gsUTXBGY22JKbWPCt
	 IMNQTBYa8s+vHdZTfq+Ng2BlqQ/N5wwD6wr+Ko+2+stGe/L6VBaMJi/YDIeDziAsxhedc
	 WyUmXI91rFoZEmYmm5xIcM9v85kg6lk1kBW+iqOEgy4Zny+Q6FII+Fr3ybkYviVS7rLYT
	 8GMJO2peCA//BSOZO/vo7wcOrudyqpBxEk7F9R/zHGl0abQPIjLIYXpOiaSfmkfFCAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798583300;
	bh=4FxcR8yWIC7j+gstDrZ3wplz9aJYZimxZrCj4EAZATs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Pmc1NfTfszSq3noXaFIwlFk6CZIgrA2+cYIVabvqCQUR+br4teeh0KG14ottCfyW+
	 /AWFXSpd3iCLyjYFHOinf85mIaq/1xvEHHOnFf4s78UtwSHRtzIA2lrOVJrlvVRO4/
	 bwKhkEVLR1b3tK3ck683jxSoantOUT02fq61O+gpvYr6jDY/CRaYORUYTVGe5VQoFj
	 5y6mGAUu1n35aAnfbCR2y4VOFZ9fsCW38bgkQlbJypkjvS/LQHkHMkQQhz7c5F9egY
	 ognZUNhM+gDYGE8ujTSYkZc6MDSMNco0G9KwtpbpxjdbRnBAH8MNjNWUks91v4Wdnk
	 hIpIU78mZoS5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 316FB6067D;
	Tue, 29 Dec 2026 22:28:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A487760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C47A808D3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id axIf6otdpWr8 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33E2F80796
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33E2F80796
 for <buildroot@busybox.net>; Tue, 29 Dec 2026 22:28:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id AC5931A1CAA
 for <buildroot@busybox.net>; Tue, 29 Dec 2026 22:28:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 78A1D604CB;
 Tue, 29 Dec 2026 22:28:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6BDF311550051; Tue, 29 Dec 2026 23:28:10 +0100 (CET)
Date: Tue, 29 Dec 2026 23:28:09 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
Message-ID: <azQz9fulQaT1nRQt@windsurf>
References: <20261207080406.273027-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207080406.273027-1-francois.perrad.86@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libgtk3: bump to version 3.24.52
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:04:06AM +0100, Francois Perrad wrote:
> see https://download.gnome.org/sources/gtk/3.24/gtk-3.24.52.news
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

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
