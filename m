Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF82606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sja+9gBY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=X9S/2X+f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75BB880EE7;
	Tue, 22 Dec 2026 18:39:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TlmsLq9L0cej; Tue, 22 Dec 2026 18:39:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B49B680E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964754;
	b=tcNo05xwPwjK1irU+9sx+a+rCrwwIkRKYhzQHZSVakF5vdIHw6pqSZ47xwwVv6tmyO0f
	 OEQJnG0d5d3Yo22+BhCUY5oHNSlz3dQXwDEZL0XJ/it2pW2at7zOVHeCQObtYE3FTmZF4
	 p4uTcTw5xnPE0T812/gS6EX1qqdxKm/UB4brmnaaaob/ZYzdEX1OfF8ST9XI6kqdVx7dY
	 FEPSkjmhIZ5vHJQR2Cf2xUM32Q7RDfiqgMNhM22IRAZyeHCZtxY3gGodsMdX8Vmz69X9u
	 2y137YKDWNXkpACfaBPPQrn1mkoyLoxuUoYTrqN0oLmoTFEpJ5AUPvK5VO69MM+x2aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964754;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9ZL5EaGT+/CaGPCtWNcoPhIXF6VqA+Cj1M4iGGh6kO8=;
	b=R8oVv03JN5a5ouxAGbRZDcVb3TcNB2GnWSVGCoW65rNl6XZiUa6TT3SwuzMTTOGOlKO+
	 8v45pCgN3+zOnA4HS/e9KPhuGNSDmWPGBwESaVnc6mj3DwEuD0TYes4stQT48IE9/JhqM
	 tG7oApAqYu+1x2FRjsYSpIqnxFFvR20i7yyrxE1tHRklpuCUS2WI//+Zou+1+VPNX4g1a
	 1bbQ+1RxlIiRYkCkMWnGKgZOZ6ZKoX5IX8bHe9IOKAWjhd8tsGFeaO64KO7vwTH1dbuNo
	 gOqTHEbhYxcxq5FIY7e+kNMlffH/aOqfIpudTyaFgat2t7NjOrhnURiw6NSHh84TSfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964754;
	bh=9ZL5EaGT+/CaGPCtWNcoPhIXF6VqA+Cj1M4iGGh6kO8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sja+9gBYfSB/+sc6iadmtNPngxB8m52SBb03PlTjjX6c9sbd7VpcHsfOeXkNtpnu/
	 y+t7qWWqYMaLnaYTcJ/qnQdHLpD1elim2D1TFzCDc9QS6opXXs5DW+8KCYqxQ3rK9d
	 eShy2SnamqHFh6Z00CPmpYaR+GTjz4vSAoakXKB0WlYwKTlV8RxHA+hRWRgO7U4vWV
	 SUUJHb7V8z/ELjIfehLZffkqCgAP6DpzX+bId+JdLTwINpQg5umupAumYP8J//L94W
	 jHOkdY4lzWNtuWuogju7Pc3KjGwl1REHbUo8+GESQ6dkFeScCYSo3NkcA86DXultRZ
	 TbjX15c0TZXiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B49B680E9C;
	Tue, 22 Dec 2026 18:39:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05620105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB55A40670
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aZfVDDyqpr2Y for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8391E40635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=X9S/2X+f
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8391E40635
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lQxAW4L83fQg4lRxTXG4; Tue, 22 Dec 2026 19:39:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964749; bh=itmtO5bxNqFesP0OpZvDmrYzmWFW87Nrc/+g63I7meI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=X9S/2X+fTmYaj0o57176LRx3AObHmA12jdfPa6y4hgAGnuxkIno3elj/kEWa9OzNC
 FJg82FiH7AWT/76sos1ZeC3LnSPYzbGhccEx6cG3BqrXmw+vbu4uSXeacQpqJtmHpS
 6SU9v0ajD0MBsC6DJdACLwz/VZ0Mw5zOdJZnUJrj3BebVpra/fyP1I5bLyd9QvVtQx
 JeOzd/FUDSwQZYVLDpaPqCVcRtjAQK3u22UqDw+OJCXn9Ly8VUioXOlAhMEBQtyV0O
 osTNWxdvmX72672Wf/hAawHbsLRtGTUVHIIh42lXRz9pmKkVPLJgZ5Cn5t6FwLePuG
 H4t9EFXRoCheA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: dario.binacchi@amarulasolutions.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:08 +0100
Message-ID: <179796467254.2252777.12102913418693050657@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260430174619.868510-1-dario.binacchi@amarulasolutions.com>
References: <20260430174619.868510-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHGa9ifmKAumLJApBzhbSZym3aW89bzDSZ2B0n654ytufm+5XXNFVZ0UWeotokbv3yC9IqZ/dD23PEBIqyWcy2uAkWpbvUJ2o4za9Zisxa/86G+naISE
 1j1PRsH0Fm/b0EXgoA/S3brEjBwMAgvTNIeT5fUhXoZlWk6QGkRw7DtMnEq6EpMvBRumWSYmvcvw8h32ALDpwjCTu8tIjjXo/MNpvDcsWkA4VLTMiESikGdy
 Yczqq7+eNev+l4vANoP7JlQ0hRuiKNiDQ+4D7PpGiHg=
Subject: Re: [Buildroot] [PATCH 1/1] package/libfwumdata: new package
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

> +LIBFWUMDATA_DEPENDENCIES = zlib

I merged the DEVELOPERS entry locally on master and built libfwumdata
0.1.0 with the Bootlin ARMv7 glibc toolchain. I checked that CMake links
the library against ZLIB::ZLIB, that libfwumdata.h is staged and that
libfwumdata.so.0 and yafwumdata are installed in the target.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
