Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F486606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=icay61zn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cnYz9y1c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D31D8100F;
	Sat, 26 Dec 2026 14:07:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DW_eWDMLZdz4; Sat, 26 Dec 2026 14:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7148D80A5A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294067;
	b=Mv63fAwJvhpA1IXjeUhHwC7vIefQCB0xNGD08kEUl/2UZSp54mIX76czPTiRC67RCJuv
	 lefE6NLCgKD6B1z+WL99dwA/I9jU6y1jlNj6nfioWTKzuLLFQyATtBTfjPbAmq+ProUak
	 AGYFWUs63Upg8iO0rNjLT1QLRWV4yibRckt6Kor6o/OpmXBF6wj9x9Am51DfST7q7gH1z
	 mS8/XQIKY7xbXTXpn13UCVsf96onQAhmQH3dsj/ngr2oyMiQRHaPvRExz+pobJgpOyR9g
	 HeF7lwolLcSlfqh7nTh2rOM+LeFuR1g8PUPkOOy6jxHOoSy2BnkCsOgYUZCVnVAS+jA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xdGQzlmq2VLUk/HULvZcqohBIP4B9rwGN0TDnRKZAY4=;
	b=hAG3q7KZ0MAUubSMP8eXoUFn9M4VjdK5nlre1KZORaqZVJ7q9jEXEFaFj5Xf/uLUbEON
	 6o/DaOhBQunpIJo/0V6QGkbqMxjVAOhFKhnA05P7GVEiYRzhQMKlt+4uftkWQQFHN/Mxf
	 BHOluVwJuLbqJmG8yIpeT4l0vI48O0xfttJrnEUcRS9di2tk+u5l342svCHrBFyqlHMq3
	 QqMHr2S0vFOQMvEB3WrM+1B2Ouh77+NODvog/hsq+Hshn3Tep+9B7CihRFDLmRowv3Ics
	 mN0/HwqHj68+1Tt8oH3BHFm09ZBB5f3jR3DxoepSzytsoc84qt9VlfhFbOl+RBAipIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cnYz9y1c;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294067;
	bh=xdGQzlmq2VLUk/HULvZcqohBIP4B9rwGN0TDnRKZAY4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=icay61znwe0WNy8MHq4wZ/1DOmYIh2sDH1gQicb+QUz/WhiRxutLS7T3MRPpdKVJj
	 Pl8yhJPEh65UdQ9J2Z2vdtDmXD4VWB+0Txblb/wZqwg1TmQUj6sixpkoCds/2vKeL0
	 szdz72QcApSbq7s2SDw+RJt3S/kCvKIOnbWPuRH5++kSds26Ffey6k+b1Grd34eHqg
	 tG6Eh+OZKRhXSnSa9UBdTXelDUW6s3cW/Cb4svJxXWjKp3anL+pTZLNPvg98h6rsYB
	 jM9AcsxFFIoxIakE+yKl1XLQlcNJDn/nYOe/U1iV+EiM+c8VbGsSOLMAVTGOuwMePh
	 zqx7YgtH+6hvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7148D80A5A;
	Sat, 26 Dec 2026 14:07:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB5ED2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BCBFC80F72
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id COjhJOMw11Og for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B9AB680A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cnYz9y1c
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B9AB680A5A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQwx7XKJct6mhSQxxIJkh; Sat, 26 Dec 2026 15:07:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294063; bh=Qdzg7TEKH4HSIDIH7M8hsKz9Kl1FP28yxHOEtnKlUrI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=cnYz9y1cJOiC3hlqtSUGsJ81RYLSrZDKnjNfFbYHy3KQPeNfwIQRkz3PdjZDUb7Ao
 BUtFASr6AfoFPKrvdw85h6w9r6cBATGI+U024ouAYlb7+VdlWS5tyDASipP6Sr22GH
 YUi77Dxn3FfJ1MwawEJXSwA6MD5UjL4OLKx53XXGthUF/VG8Hu7f75MDRl6zTDWyZ/
 8a5YWwkATqG/jLo0j11+o0Ngz02BZtHWPmRLV76wQ5yJadvxcEZuCxyY8EtLskv5ov
 XYuVOjryWFeJCZFtlV7V5Ijrhvm2xMmhR4+CCdFAe0K+mMu8Y8+M/ijhhON8e/Uf7a
 BJX92EtBEvZ8w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: thomas@devoogdt.com
Cc: buildroot@buildroot.org, fontaine.fabrice@gmail.com,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261104221541.391611-1-thomas@devoogdt.com>
References: <CACXRmJiBtFOHY4_nTtkKXn5CwN0BGJ+vz6b4bCC-bd1XX2s+tw@mail.gmail.com>
 <20261104221541.391611-1-thomas@devoogdt.com>
Date: Sat, 26 Dec 2026 15:07:43 +0100
Message-ID: <179829406328.3112765.8777174655248505900@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOvqkGI3VO3+jbL1zfn1VRZFv6tF29xI4iIv63vFVbD/g5r9AfWGiRHZ5SU93PvLMNApPuBdqNOIS19apEbhthxx7axyds8VFIThehibTVKMhclVMoh5
 BEbRsp9ybuJfyULsDWiH3OIMTKpV4sS5XqQX69KbWj3Br04EEtzEzj6nUOUqEN+JzCRI3jHSMdMnsx9vrNDeBusF++eYXGkDVl6RS/kbyq1HPRYUXDLom6GR
 MyT0O5nzYsMP/j52zX1d7mdG0SqcTZ5dVESod+NMVZJRfdoNq3rhA+fsWDIkjWTc0H7I90M3TjrFV45wSxsaaC+U97WLcahrsy1QGWJOo131LZ8XH7fJ7ZG5
 GW9+WnKP
Subject: Re: [Buildroot] [PATCH v2] package/libgtk3: add missing direct
 dependencies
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +ifeq ($(BR2_PACKAGE_HARFBUZZ),y)

Pango already selects HarfBuzz and FriBidi. I checked GTK 3.24.51 and
Meson probes both directly. With HarfBuzz enabled the new dependency
list contains both, as intended. Given the existing Pango selection, is
there a configuration where the HarfBuzz conditional is false for GTK?
An unconditional dependency would also avoid tying a direct probe to the
X11 and Wayland choices.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
