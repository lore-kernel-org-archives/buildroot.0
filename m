Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346F8606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vjxi5YJx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07B9080994;
	Tue, 29 Dec 2026 21:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BAWQWORMLiML; Tue, 29 Dec 2026 21:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2748B808C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578841;
	b=K796ASApVwXBUoljVuC9hLnOjgeZhXkiXuoztHWw0cOiqkDpVff8Xj4hEGv5EEaOq5j/
	 LkQsDPdyrMv3fJDbgl17SpLiR8RM3km50M8/86lySVJIrhZdVvHg4+tQ0KlDZiRAwix2D
	 EJaHo7F9LdWqSJii0Qfh/4RiHl+smuPnMdZ9cQSeiw8xMAEKird7pt3zesB1I4+FocLuI
	 lfjRdwBgywkrjnsFDAirlUZuJ3y5iKYKyRylrR0QnvZMEE/QcGC8ksg72fvIltrfczb5I
	 cCL7+2NlJKCN23fM4y7dvjCyWSJb8f7JAD4Wse7AnWnc46BudPV2qAjQ1+rvc4EVszg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578841;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YXlEOBNLbylrDpDqvmhaVIzreljsseuQsa/BT0scykI=;
	b=oHU0ePLFD8KrIpO0qQXoh4jPTwNfaIESgka0EBXNXtsfkipXmq6MqVwarxKziSENO0y/
	 FmlC+mQisdQI2Hb8y4uh5aBD0+QRkcqlMw56isVL0AIANF7kQ/EeUeTkgXHl05aUx97ke
	 CDhxlUR8w8emEDvLcun5QGopqU7gjR0RUr8rJTpzmZmr/GEkkunnETNFFKdntn8CEJpCU
	 5Osd5I15T9HpJqq4fcy9sL1dd7vUqGFbA1iBmi7hEhUObSSvYN1WAFKqXK//s9G1KAP7t
	 t7zYjzbJ/TuaBCL/Oq9sdWzzz5LUJgx2BpcIYpBRf/3j+ZQWDaVtfzQANHtNvFSbAqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578841;
	bh=YXlEOBNLbylrDpDqvmhaVIzreljsseuQsa/BT0scykI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Vjxi5YJxZ6ovvrggmjNmxR04N3vNE1e0GboYELsZVwp3prob/BndhBxfxEEDA4Uft
	 P3M/7CxxsFWftvHPW7fPFiqEiZUnPdPGf1wsIUz+lOdw24zjWaE1aESre5qNGklxVZ
	 vNrgJJB2CvbkEyya3tT5cULEyPjPe70/kBVqaOWb71Vf9K8RlCBwrCK/+KgF+1t8UV
	 QTVHlhwU4kvwEQlHg8xEMrU35flEqfh8xn/MP4p17NdUMan4K8ol/W/YfAoU7mt3WG
	 sBIFD9HqgrkxFuS3ZRvn0kxzg217772q20GoALyWJB6x1DS4Sry0MMgoS6MAXbZCuO
	 FGn8oh7jF8T+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2748B808C6;
	Tue, 29 Dec 2026 21:14:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 458203E9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B95A60680
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i6d-rg1t1QOS for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 54E2E60681
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54E2E60681
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:13:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 98BF1C1BDDE;
 Tue, 29 Dec 2026 21:13:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3C1E6604CB;
 Tue, 29 Dec 2026 21:13:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2171D11550051; Tue, 29 Dec 2026 22:13:49 +0100 (CET)
Date: Tue, 29 Dec 2026 22:13:49 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQiiifpNIm1_N51@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-10-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-10-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 10/11] package/wayland-protocols: add
 hash source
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

On Sat, Dec 05, 2026 at 03:03:08PM +0100, Thomas Devoogdt wrote:
> wayland-protocols provides an official hash for its releases,
> so use it.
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
