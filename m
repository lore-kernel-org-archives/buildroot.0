Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D575606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sdfvcbx6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69F71605D3;
	Tue, 29 Dec 2026 12:39:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Usqdw3wUUpc5; Tue, 29 Dec 2026 12:39:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0438C605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798547987;
	b=Pn22ZPoctE/1lflCf7PGnfyoBQld7L9KX5MeneNIiw6Su6yoVhNklVzzYNrdaTgIHm/W
	 ljLqdPtpMJo+op3QKatSiNaRWM6fDwWWwtM0yLYzWjM7JFrmHQDKMdq29vY9iyCwi3oM/
	 A+hIqgoGP13VNyqytebjPNyrQy+ImBiDbO8R7j8TvWtLym13cW9e1UuePk/dR8tFg8NIL
	 UOsR+0g4hZw2PZEWJVz2RX3VmLGDpM3VH6N46WmPf1NKr6+VDzozQ08l8mzni4ZtZ3/vI
	 bMBZUVCZ/iR4c3jjArglQqfrmt4DF4a9PPWdBRFndxRQbn57091I8yJJHxRXQi1KbLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798547987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qbwFR9QcTwDOmfUtknbvVxTtIAqvNPQHM5DpyJReZ6s=;
	b=RJeoUkemeCrjeTt6kmyf63K6+Qcl1UCTLhmSz8j8Rdlnn0zlNlZogC32GkuP0NOlUYYn
	 yRzWhf/gzK3HPj9NZalC+FeHXS/YQqQwvphkmhJUcu22QU9GBSB27CSzkW/72Ytwx880I
	 1mDIJN9Ux3XDqNwsQcC6/rfgNsYZ0eZ5WEDvwDvkX7NSZTyAUjUwXbgoeGYhy/cNtbcXu
	 FESODpkjfNW8TemW4m4OySxfdDoJlVgMYJYVtFdxCM83I+chJg6aV60DUfo4535CKFnXq
	 1iymsHxvUUPWM01oMOma8VfMvZ4vWS3l2EjA3HaUORaotrGtBHqLo9G1SVORnxqI7Bg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798547987;
	bh=qbwFR9QcTwDOmfUtknbvVxTtIAqvNPQHM5DpyJReZ6s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Sdfvcbx67QdyO3IXUY8zsvQ6jPGNEH9v2y39zupm91j7JsrhsMinCCzAXNNnyLG0n
	 Aw0qrxlQ4jSx5S9fIUVxIa63ftCF/RIwcUjs9ajuR1Q99yTqk7NOcPjagVqKQAIvBK
	 BV0CaZRcS166ZtJ0oSrlV2VsuD+yN8rzrvM03WTq7mBvJtnEZGjTuk1Ewshe0K6adH
	 +ItSFnGbBRkTsu+NCNBFV8kNQxTdxsUEEH2FdqjJoU6uxtSu5TmYYNrYCUiZoztalb
	 mF9swUFcpAsSb52a6XmPAarFYu5zcLD5bYy0EPLjRGbieybd0VPAvKR17f7bZ1MpOX
	 os5aeous66FNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0438C605FD;
	Tue, 29 Dec 2026 12:39:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 44A969D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:39:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3604240367
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:39:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yA1RHrm1fpk0 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8174B40363
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8174B40363
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:39:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 088344E41B28;
 Tue, 29 Dec 2026 12:39:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C3DEB60772;
 Tue, 29 Dec 2026 12:39:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 45E4E11550051; Tue, 29 Dec 2026 13:39:37 +0100 (CET)
Date: Tue, 29 Dec 2026 13:39:36 +0100
To: Robert Nelson <robertcnelson@gmail.com>
Cc: rabenda.cn@gmail.com, Kilian Zinnecker <kilian.zinnecker@mail.de>, 
 buildroot@buildroot.org
Message-ID: <azOpdsrWc-bUMqer@windsurf>
References: <20230821223337.9402-1-kilian.zinnecker@mail.de>
 <20230821223337.9402-2-kilian.zinnecker@mail.de>
 <CAOCHtYj+02YWQy7pTPwK=LH96fW4cRgPhXS0cE+CXHNmwZtL-A@mail.gmail.com>
 <azKIDxfUusBm-AgX@windsurf>
 <CAOCHtYhcKoEokiG1Vf6sL7Pi8+DYiFXT8nzerkwXT-3Tp2w3aQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCHtYhcKoEokiG1Vf6sL7Pi8+DYiFXT8nzerkwXT-3Tp2w3aQ@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1 1/2] package/xuantie-bins: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:16:20AM -0600, Robert Nelson wrote:

> My contacts are long gone too..  Let's see what Revy has adding
> https://github.com/RevySR
> 
> https://github.com/revyos/th1520-boot-firmware/issues/2

Well, this has been open for 1.5 years, with no real action. Is there
really any hope of fixing this?

Also using the Apache license for something that's providing in
binary-only form is somewhat strange, no?

I'm actually quite surprised that this licensing issue hasn't been
discussed sooner? How has BeagleBoard.org even been shipping BSPs with
software that cannot be distributed?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
