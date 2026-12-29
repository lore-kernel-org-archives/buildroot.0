Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3EC606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U9vHFl8i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9226E606CA;
	Tue, 29 Dec 2026 21:09:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ypDoOoyK76d; Tue, 29 Dec 2026 21:09:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 896FA60697
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578560;
	b=AaQRc41ugGV6nn9YUz6+SbFrVaMB5mQZsoU5SsQkn/eZIqIwzdtfU+xiJehzEggpN9N2
	 0pTSvQtAmkR1TIxHVHt2VJZ69vKMV5yJUNYW+QgbOmoGW7DAEu0PlEaN202/A6a9nqRoA
	 6iW7WitkAMDvUnOdhpqmifN/AT1uPtiPO321nNr54cO3iqT6DMm6m8z6Z38hhr5+UBzxI
	 sdnjmKWmRyqA4IKX520y49rK4yJQSbMyW7+JDNxrGB1X49BA3tM48Q2zSJc9kVhemx3iF
	 Z+7CVkXXb+/OMeDd7b4iqbi4Yd2AeFfVY9qubBkZnU2DxfcH2az6vHdSGKCPvDWP2Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Cs4Rv2VG7FiPQnPZBSNnkg2A/e33IUYAiS5jLmLyK8Q=;
	b=FewCiqBbYbzFEER2l3GTtgY/X2wrDzK84HgQMPC4QZ96vTNEwxn1YaeQSGxACOj49qHL
	 sTl9TbP/Unbd3oIRYwCSc+r55b1DEi+2m5xQtbI41FJef2OcIdYYKb94dv7kzOyrNjDz+
	 HmjFD5t/qFWl+KUBExS1pz+NN1koSq/ztLBdVkd/hC2B5yrwaCVNHcpBtMfFn8SrsjGGK
	 r/tu2KzNBjKKbl1XniNsbcOaQNNcy2ALZAqzVWpIVQF2xZMdpH0g5aNbmeP6eCixr0gmt
	 5ucEsKmH3I61X/3dANEt0BMPrWS9DXhQ4LOFGO0ZYLUxeTzpgvOWOs5OJtajEoqEgfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578560;
	bh=Cs4Rv2VG7FiPQnPZBSNnkg2A/e33IUYAiS5jLmLyK8Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U9vHFl8izUR8jzH9OXfn3Oux/zy+QSB4r8YDeosxrslkNqwpizVM+csmb45Ulz8ml
	 d9NShgGyFvEf//lqHGHgVki43WaMTPgyPz0d/NE0RlbiSE3gQbR33cFhX3NC+A17D9
	 IQOH1P4+NNfCHEp01y8DBU/Fmdh7fC+pIQ44/JT/jqFf2oUFITtf2kIJJbyXaNCZP9
	 wY1jJcvfXMBfnzMA93XgZzpLdBWS8ijatHKS9BuDDVyyx53gsU1GeFmNn3CI8a3dhH
	 THmeQJBqlby7Tfw0jVkDKD5Rl2JqfgQc26VA5KaZ1cAIzZLn12Xnk1tA4wwDaahyi4
	 RNk0fbdR6bsxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 896FA60697;
	Tue, 29 Dec 2026 21:09:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CE7EDA4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:09:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F334808A9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:09:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HsSvXaQOghH7 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:09:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5B20E80874
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B20E80874
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:09:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6B6D8C1BDDE;
 Tue, 29 Dec 2026 21:09:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 12012604CB;
 Tue, 29 Dec 2026 21:09:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A220A1155006C; Tue, 29 Dec 2026 22:09:13 +0100 (CET)
Date: Tue, 29 Dec 2026 22:08:15 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQhLWqYNBjDcGO3@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-9-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-9-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 09/11] package/wayland: bump to version
 1.26.0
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

On Sat, Dec 05, 2026 at 03:03:07PM +0100, Thomas Devoogdt wrote:
> Release:
> https://gitlab.freedesktop.org/wayland/wayland/-/releases/1.26.0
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
