Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12202606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nr2/aqK4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE03440396;
	Mon, 28 Dec 2026 10:04:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EDa_ax5PLfp8; Mon, 28 Dec 2026 10:04:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 050C8403AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798452294;
	b=B4BCuRz3/XYyI/jFMk/h9EQ64wX9zDLjLkdKevSYQXn0KpK5+1vG6NzNQaVrpFqXYp0Y
	 jMG0rMlVfbUDxGmb38uDKqg1cO0ZpVOHOvO6OOdO1klslZ6TiZhzbEN3HYfKgluTzMxXN
	 ZH4EIR7C5CXKx6vTOCZ8gYP/Brg/xlPZwmYZ1k4Ik2urcy1h7uvjJYC2t/tICJL1Wwsi4
	 BH4qxLjD8AmxiM/66ixK5fPY/D3vEil7qqHR2vzQB6JVizd3cO3VJH77dFeJiQma3Ay+u
	 VYb6ML5UlewmfCvrJvqQPCuqMo1iFSEYnvl/XbXt/u+/ZrCOdtKxZkkDu6LSTXUMEdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798452294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=x6YN1sCdRrE2WHL35btYkUmRvvg4AOXhH7FQcwns0CE=;
	b=V2sK56qKbISgNxPcyI/LXMqPfW9MaKNtTbHncRJlGR4u8AOw0Tmcnu4dVHaorbReX4zN
	 CX0Zlb2pzgZmPA+/I/D7ZBQtEWKFuxq30VtBDF8FJ5MNLhJEPSbiuLsanCy0wuo51UN2d
	 YZa95lZ0jpfqjVbCLKmmb8p07EuJHStDKrQ5ub4xkeElxD4xMejxflLiEwabiUgoSw4/p
	 wlUl33R5CwYjMNHV9BiteLwtcTq9FNISRFYPm/nqnRdZ0/TE8KNcYUSxo5a3RfJQlQtVv
	 dxnpfsaKHF+EtNE8X51hhK00gf83vv5aTNVJMpPC54anyBtM4kKC2xl+j0DsT/Gy9DA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798452294;
	bh=x6YN1sCdRrE2WHL35btYkUmRvvg4AOXhH7FQcwns0CE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nr2/aqK4Xk2gYdMff01E66tOsSedYERRb0G+phFFRkJeDvylM8JpHysneLNB9SNEH
	 zJJ/hMps7tgCD+YPbIK7fRC/IowXjhZgjbPH16EvqciYeyQtDC7fVqrobcDpDKMl5t
	 50S7FI4jGd+gK4B2RU+gQG4kilkGUuOi5d5nMBNbR4m0uHoEtv6AzDLh7bQY1lY2fX
	 ek0YvSoLrXYh4/j3qSBENUm2DQqgbdcteQ2bXKNWM9DzKg/7vrMy/YtRCMcV7GCr+V
	 jdQJqQBYaft2tb3aknMX4fPzYeylICSIXV1rlaCpkk6ysJAGw/5Oti1IqsaEIoyDAs
	 CiA+6vV5fNDSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 050C8403AE;
	Mon, 28 Dec 2026 10:04:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D6DE42A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:04:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BCC446060E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:04:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ODfsk9RoBGwr for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:04:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DCF0C605E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DCF0C605E5
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:04:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id AF8DD4E41AFF;
 Mon, 28 Dec 2026 10:04:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5B75E60776;
 Mon, 28 Dec 2026 10:04:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 63C3A11550051; Mon, 28 Dec 2026 11:04:40 +0100 (CET)
Date: Mon, 28 Dec 2026 11:04:39 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Alexey Brodkin <alexey.brodkin@synopsys.com>, 
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>, 
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>, 
 Vincent =?utf-8?Q?Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>, 
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>, 
 David Lechner <david@lechnology.com>,
 =?utf-8?B?R2HDq2w=?= PORTAY <gael.portay+rtone@gmail.com>, 
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>, 
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>, 
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Message-ID: <azIzPVIJczqUBGed@windsurf>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 00/45] genimage.cfg: use IEC units in
 comments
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

Hello Giulio,

On Sun, Dec 06, 2026 at 04:09:57PM +0100, Giulio Benetti wrote:
> Giulio Benetti (45):

I've applied the whole series, except:

>   package/genimage: add patches to support IEC and SI units

because these are really feature patches, not yet accepted by upstream
genimage, and we clearly don't want to have in Buildroot a genimage
behavior that is different from upstream.

If I was the genimage maintainer I'm not sure I would accept those
patches. In the context of storage, the SI units (multiple of 1000)
don't make much sense, so why bother supporting them?

>   docs/manual: document the size notations of genimage.cfg

And so I have not applied this one, because it depends on the genimage
patches above.

One thing that would be interesting though is to see if we could get
rid of some of those genimage template files. For example some of them
are just about replacing %PARTUUID%. If there was a way of doing
variable replacement in genimage.cfg, it would be nice. But of course,
this needs to be a new feature accepted upstream before we can make
use of it in Buildroot.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
