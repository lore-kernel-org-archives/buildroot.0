Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50082606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 20:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tmc6r6SO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CACB809B1;
	Tue, 29 Dec 2026 20:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbEZMnw5df5R; Tue, 29 Dec 2026 20:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D4448808C5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798577685;
	b=MMhoPSBHqEq2yE/30ywQREH4pJWOm3lUAJRifVJ9h53E1lYywRb9sb4cMZPOWBRAdKGo
	 Eh6S+bEJOVrPWMQ8PF3RT9M5ktP9L6dpJOsEkPq6giRGvq/7j3p+czXdXK0Dqg39KUyZ2
	 G2YWVeOmSX/ZvocYyr3u+2a3b3nBAbt51PLpKEd8ZsF7V1Kopqaw2BN1gY93UT2eVHIhy
	 jrToS2Q48PDednPjjqBq7LhUArTOyiuI6tELkkXq5++j7GnsKTLKVRiLDhdY+3FWDeER/
	 syF7H6IZqCgmBQsPmBCA5a2vpgYo99Vdqw/zhT1qjWGk8GlYhlIfR5g5IvTuxxfi1fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798577685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2NagZkkS4fH80hp2qGz6blwtOqvoXJAbcQi0QSNSbao=;
	b=EkFqpUP7dcScLX4hy4bjLmI+vgwbXOflvoxjBFzORUNxLST39APzcAr/iLCJ7O5t95JV
	 vP1r0CiVATdX8BkP6YZHlrHuMgON+u10tETmgk6DWpuIUAh5gPzWUwquWk17vS15K85nj
	 vR91MqE+8hbEg+x5gNyw0qjuszGxIhtgYL5U1c78MrvqkQoWBMetTF9BBhlHXwD0TiviV
	 6Yz/vqKmdV2SLYyctfUiSJB0eeEVwlWGvR3IP6wDFLO36W9cR1DOsdLZlykg73FXfynui
	 EQMRa10AKa9Nwx6hphDuR6uxLnwWfVDz2XUeyxEf7DrmKL+TgC7NdEMUm+DwUqcxm7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798577684;
	bh=2NagZkkS4fH80hp2qGz6blwtOqvoXJAbcQi0QSNSbao=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Tmc6r6SOV0rccCCzcRnH/2I7+W8UYr2czOcYGdERsCPfz4AhFmDGX+0LMZHnYksfO
	 3W1IopLVPimeBx+/TLEQS+p1URCcG9iEGcohskxEjy6OMOu/3sJGJLsMu7aSOZDx2M
	 WGEbsywxwsX6Y4hS0MRV1q9vo11Qy1Uw/IEUgZ3O6s1liq8bmv0xjrKVm48jSx10d8
	 /lldvHC81+TCFXlVXsgzPBThsPJYuI08r18XFYXouQKSbMIL4tfUiDOMgavZCiGanA
	 YMeAHsOKOIY+mIohnQZZOZFobXBBgDq7GrA/4BHTyyINiWA6We+3Gs6bED6NP4kYtB
	 J4MVe/fjCnBZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4448808C5;
	Tue, 29 Dec 2026 20:54:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 78378D7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:54:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5E4A960697
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:54:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5EdoW29fSdh4 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 20:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DD0C26068D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD0C26068D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:54:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 54F524E41B30;
 Tue, 29 Dec 2026 20:54:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 21CEB604CB;
 Tue, 29 Dec 2026 20:54:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 042F211550051; Tue, 29 Dec 2026 21:54:30 +0100 (CET)
Date: Tue, 29 Dec 2026 21:54:29 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQeAUw9edLpyJiS@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 01/11] package/at-spi2-core: bump to
 version 2.62.1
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

On Sat, Dec 05, 2026 at 03:02:59PM +0100, Thomas Devoogdt wrote:
> Release notes:
> https://gitlab.gnome.org/GNOME/at-spi2-core/-/blob/2.62.1/NEWS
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
