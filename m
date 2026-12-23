Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F32606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XHEJf0/0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZfCFojsY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B92340B1B;
	Wed, 23 Dec 2026 08:56:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oINpSeDrmM7a; Wed, 23 Dec 2026 08:56:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C93F440B49
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016162;
	b=Qso8Orj3fr1ziv7pyO8xVLCCE6IMkXHUiyM2SIG9ecnApQP2O6ltOFANYiPA2pkvJAjJ
	 A3GTXkd2i01XSvn6YlHSb4j6P3YRmJIPaU7VUvFIFbWrrHrse3ehcEAL1Oq1KVFOjEgnj
	 aagScf+UAZ0dRtL1QxdrRvibVe5hP3Agw/pIH/D3HuEixUVkSAHhBSfXh9/GzZc6YyeXA
	 1cLCwhH7Tietuy6HB0AS6X6haXNZdasfXkGIw0gFvZRFVy+dsbBR28FDwo0ZCGvdWPsSP
	 d/ayBDZVXmoACjZ5PuotGokZIDQhKU+ZrUnqXy+uOkSV92J3Fe7Yds5/DfrLLPzY4nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016162;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aduMIAQuB4QGeBpu6M+byrB9jesfh40FVOhk9I/m5Bo=;
	b=MsBa2rq4MM+PlCPeF1H9+U2f1Tb18mnnzeGqG6Q2IFuGGXh48PdeHKLHab7HW7chrthy
	 uuM3eIIF4bdXGfYKtJpxY+x4kpFYJFrM3iZg1ap65Oc4BgRXb69bm4IAslk7La4g+CiI2
	 C0P9/uBNGdP+LX6wNncVb+JQw7En0lr/j9tFEMRi8XqXLBv+WlytiiVErKC4lu5jTSDvh
	 oe68DRGSo/J2rkJAVR/8cRa/H8L7eH/gwyY/OdLEizIpoi4BRC58nCeAkcaVo3LfF6tBi
	 7rWIF14fZzheAK/pyFvUj54sHTkrCNR4S++PgISdIQw+IlTFdTuinPpfkZJuFJ9LiDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZfCFojsY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016162;
	bh=aduMIAQuB4QGeBpu6M+byrB9jesfh40FVOhk9I/m5Bo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XHEJf0/0vlziqgzIwZK7qT0B/Tj+yeJIfnzTGC0ttqf0ZORQ/JSF+HT4jeQTfIAFJ
	 uV2J3g7y+icfFJZvvO1qTQHYvBqzA3JOAS58Z9tNzh0dgoNkwKyiimyixBexPQP8ky
	 Dad9NMONqixmOMgmBlHeu6j5CqIAirNSUwgIDOTU+tG3fQEoi+6u9l8ePpt10EVndF
	 3Rv6mtDpRL3dBu4jd5GMMTChFGQvz3D7UNOponhgqIaColDBZ1ozode0FvzYb+SZmt
	 knEROwEm/IVBMbgkBIT3Hwdc8a286Uoo7Bp6zLtHzKLVyY2m27KpiBEmUf5OqxCVLe
	 hoCe8pttlJWzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C93F440B49;
	Wed, 23 Dec 2026 08:56:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C2572F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B6EB40B53
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ZUgW64Wbgf6 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D75940B0C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZfCFojsY
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D75940B0C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8ZxQxZEV5J9gI8ZxCina; Wed, 23 Dec 2026 09:55:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016155; bh=xcrc1/qce1WExA28T1njTmzlOUu7HUTdhIZOficsi+8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ZfCFojsYh6FcJA6l8Z/4XkBUNzTSxACg8qiNzCfXueuVlxp3vsmlNk9sZs6DRiRzy
 nrjBBzD/LxmcUUAEhRZHzOiXz2T3J2qden/DPcRYoGUzO4Q/ZAAga6WrXGIKrVe2L+
 wZgpmCvmtWHkkwV+l3ckoDgB/p6gwwXtOHgiioarebPs2w17IS//KsJTyjUZWoCUeS
 nJ1VSI7OPIJqzTh73GwY1UTIc7oo0sS8GEAcY0V16Ki2fu+q8W9jY5RZ0h4xJy0lXM
 5l65xGU2+UTc1MV09KBot8FyMUC74y+pCw9m0a+5fGdZwYwOkT/h/JFGhnmJkGd5Vp
 /iMdCqUQGuWfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:55 +0100
Message-ID: <179801602285.3730859.349386291607412056@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-3-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-3-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKkq4hliGapWVn6+Fu8J5f9saCuyvDwcM8ZXXIkewL+UOOWOxvj3Ktp/Y/HhR3hhaOzd2rKM/GeBNV1roNoRCFKuWpemfhvrkquYQoOVGiKKwa/jyqDY
 3l9kb+x3sIOnWpv+9XmMSlUdU1b7DJRaheiWk+mhTJ+sfsM1Hh9OhOfyeUvapX4kjNq7tTvg/vhA36oHdR7sVmTYhCofJzSBNd0GinBrR5pNinL2piFUMuLs
 YyzEJJdViz1NfJDf1v1/5IemgQu1nwfAI/946YdYE9A=
Subject: Re: [Buildroot] [PATCH v2 2/8] package/pkg-meson.mk: restrict
 ColdFire b_staticpic workaround to 5208
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> The V4 and V4e cores (ISA_B / ISA_C, such as the MCF5441x) gained the
> 32-bit bra.l / bsr.l instructions and build position-independent code

I tried a forward branch over 40000 bytes with the Bootlin m68k
assembler (binutils 2.45.1). Explicit bra.l was rejected for both
-mcpu=5208 and -mcpu=54418, and accepted for 5475. With jbra and
--pcrel, objdump showed bne.l followed by beq.l on 54418. The two
branches reach the intended label.

Could you explain that relaxation in the commit log and include the
result of the original failing PIC build on 54418? The current
explanation attributes the result to a bra.l instruction that this CPU
does not accept.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
