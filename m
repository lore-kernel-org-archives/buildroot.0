Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90048606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 11:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OgwR7wOA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B31E6065C;
	Sun,  6 Dec 2026 11:20:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h7nsJfiNbZaE; Sun,  6 Dec 2026 11:19:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F334460611
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796555998;
	b=AgZ7EIcrNl7E9IUq2S0ry0f5rTJMHOvdDl9WLidHDiSlKaEtiDaVErs428rgBu3dn6I2
	 oKdPYR7P9pxqMPKE9a0agXMU/W8c1l+gr/va3t6eLmAN7pS43pBpzXigQkeNaiS9V/bJz
	 CslbrL6lkX4AvFhZiuNlM9y8rgvpLMAxeDYzZ45qryxqzEm58X3ZaEKWWdl2cS4pMi8Qd
	 iUEpyJz2+HKDTYHlR3eteIdtdUMrCn1KXQdvlTBAoJ1PjRlIXgT8fWV2SYP8m4CLtOfHm
	 JmbRAEzaZ6mqev1DGQPyRoVlHa6ocVAiqfK+c5KZIQvRMEmEhUTG5A9siZ+UbJX6qSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=iZyepvrtvORiMfs09be8p921Q0kIy4mC5JZ5Z8JFomk=;
	b=RDdLuzfNJMFOa6isqpqkqGWcHk3VPfjiZMirHVP2tsJq6mar1t/BUEskckXVFZUHaepi
	 XYILlT5+JNRaJ7HVpJFmZcXkJgyhuqlD2v239DB01eZ2D1tEfOlagvageLzP6rkLdjtLJ
	 gLv/Ov5I+4AIA3IequEGtRhYXqs9r9vWP+yM9ypu470OrYH+CkwxLSxi1R4+bbpJDIuCC
	 yaUTrhQPswCh+mIuh4VUENrVefsCOyBjtB6+XlEGZP1uvfhMdCwzAjzIO1Y2Hp8BSS4xU
	 hGCkL+j3HunVY+tWHRG4dE+u4bdLDb475m4A5D/5BP8MvULvl0CRo2+vZxPmpHhMOog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796555998;
	bh=iZyepvrtvORiMfs09be8p921Q0kIy4mC5JZ5Z8JFomk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OgwR7wOA/wPAy8ObLHqRs5ejxgpD3YlMmEVOGGXneRfaopys5LVv5vUWrb7obvlTU
	 qwS1IvMy2FNuDv6Tz3/AhqLZfmiRGSaTkT7Lm+n3AweQGtxkYVABnP12my/cnUqxlb
	 UgZZTXAVBHffMUk5B5m4MtkDo2Jnfwpa0nt/k6KaXWI2kQBKFOZh8Bqe/FNt2nprec
	 /FK5mz24GGsjZHxifBLkYUILIhsSvmIHziEG+naDHVhq2IUlMhUIvjKzZPjNxyI6+O
	 DE7MkX9nfqqYE93HAxrC0ZI60Jv8oR68m2gPFBfOH+vuWXInux4GVHoK9KaT2YIzIt
	 BYXbEwhc+EJ+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F334460611;
	Sun,  6 Dec 2026 11:19:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AE77158
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:19:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7857B80F80
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:19:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qP-5QYP0gTzQ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 11:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0BA180F7D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0BA180F7D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 11:19:54 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id B0952B00592;
 Sun,  6 Dec 2026 12:19:14 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 06 Dec 2026 12:19:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 06 Dec 2026 12:19:14 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, =?UTF-8?Q?Vincent_Stehl=C3=A9?=
 <vincent.stehle@arm.com>, Bryan Brattlof <bb@ti.com>, Ricardo Martincoski
 <ricardo.martincoski@datacom.com.br>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>, Francois Dugast
 <francois.dugast.foss@gmail.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Heiko Thiery <heiko.thiery@gmail.com>, Dario
 Binacchi <dario.binacchi@amarulasolutions.com>, Sergey Matyukevich
 <geomatsi@gmail.com>, =?UTF-8?Q?Vincent_Stehl=C3=A9?=
 <vincent.stehle@laposte.net>, Ludovic Desroches
 <ludovic.desroches@microchip.com>, Francois Perrad
 <francois.perrad.86@gmail.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, Jamie Gibbons
 <jamie.gibbons@microchip.com>, Michael Trimarchi
 <michael@amarulasolutions.com>, Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Joel Stanley <joel@jms.id.au>, David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>, Eugen Hristev
 <ehristev@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, Romain Naour
 <romain.naour@gmail.com>, Kory Maincent <kory.maincent@bootlin.com>, Leo
 Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>
In-Reply-To: <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <db741ef002dcbd28401ffba65fd58e6c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 01/46] utils/check-package: add checks for
 genimage*.cfg files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 30/11/2026 10:56, Giulio Benetti wrote:
> The coding style of the genimage.cfg files is described in the "The
> genimage.cfg file" section of the manual, but nothing enforces it. Add 
> a
> library checking these rules:
> 
>  - indentation with tabs, according to the nesting level
>  - position of the curly brackets
>  - empty line after a node, except for the last one
>  - one space before and after '='
>  - filename beginning with genimage
>  - notation of the offset and size options
>  - GB, MB, KB units in comments
>  - partition-type-uuid set for every partition of a GPT image, 
> unquoted,
>    using the genimage shortcut when there is one, and in lower-case
>    otherwise
> 
> The table of shortcuts comes from genimage's image-hd.c.
> 
> Files generated from a template (genimage.cfg.in, 
> genimage.cfg.template*)
> are not checked, since they contain placeholders.
> 
> Add the existing files that do not follow the rules to
> .checkpackageignore.
> 
> Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks for this series. I applied it on master, after adding some 
improvements:

I decided to extend the partition-type-uuid checker to avoid the usage 
of single letter shortcuts. While the "L" for Linux is quite easy to 
remember, some other genimage single letter shortcuts are less obvious 
(V for lvm, K for luks, ...). Since we want to enforce those shortcuts 
for readability, using the slightly longer form seems better. I updated 
the rest of the series to adjust to that change (test cases, 
genimage.cfg fixups, .checkpackageignore).

I know the current Buildroot manual does not document that, so I'll send 
a followup patch for that.

I also added the "linux-reserved" UUID shortcut, which is supported by 
genimage.

Finally, your commit log says that "files generated from a template are 
not checked". In Buildroot, there is several templates which are simply 
named "genimage.cfg" which are passed to the  checker. See for example:
https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11/board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg#L15
In those simple cases, it is working well.

For new defconfigs, I tried to make sure templates are named with the 
".in" suffix, but it is not enforced everywhere at the moment. Also, in 
many cases, those templates could be validated by the checker. Maybe it 
could be improved for that?

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
