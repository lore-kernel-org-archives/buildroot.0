Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91398606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=solI3c3r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ODoCmH28
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FBFF80F52;
	Thu, 24 Dec 2026 14:04:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SBrwCvE24tUQ; Thu, 24 Dec 2026 14:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8F43280DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121060;
	b=Fz42sU2534Zb3IZlcHiERjjwpeRNHjZlgNlmyV/2QEP4VHW+btFK2+3gr4r3ws++7Xp1
	 utR/KnEyms6zBCIdGkOMJpsr5rwJp5Uk13uDjAQW+4R4Z3I6ec/iSnMssedCVAmUC4YFn
	 GEtOHeQUx5wBgv+fW8X7QTjrTMhMKUSYtw54Oi1hIWNo/slxZxl3VJ7Uw9e1n+pFjLrbp
	 XsK2xsMGZjFypYtYoSbrO1+BD3iD2kSHjKiFERLWMLGl0CNiXq4/EGTZU5LFhPq3aF6lO
	 WsINQny9HEllPPJPrf9nH0invT2FZPotT64xiXAP5Qm5GngA9HqM/y9n8bmJcYETrhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fuV2zn+8pdDjAe0x+j71vohfUxi1In3m61bOAl4nrz0=;
	b=ME1bIjEi/qEHH8FBzd7mfHHHLFXmDq6KZ6qMYx8LFhX/VCV+DUqWAZcE7VYvE4GosYcg
	 qwHzYMIshlnoJdZcMsMNWd5pK0e/1bJ8IMFwAIjd7mJEuy2ZGN246Sfgc4LZ77q/Rupbh
	 ffCMEx9RtTmv+ywa/3RO3yiBmWIovk+UUez6Pi227gzZvP3TBjaRbDrjJVfc4PT4dnR2U
	 tW0Zfslv2SUiWu6zrywRrndo+FKyOLpb2/RXKXvhlG1QBjLLe9PSjbXAy29Mj1nbeig6r
	 vyjOyjS9LeRER+jBeERPwJ/fLzzD9XyZXngoH8sZzsHQM+NA59wDPHieyVkZ6gK8MPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121060;
	bh=fuV2zn+8pdDjAe0x+j71vohfUxi1In3m61bOAl4nrz0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=solI3c3rjNHQnmVTsOmw+bFc2PhS/cb+yviyf1376gNdoKZsz/Z5VLUdvwTGPJDrH
	 XuQIHUrLnyk88cTBDcTNISlvWwihgqEUxsAZ7dP05gqAdhSkYlHCs7KjIPZUXBD89D
	 nOJf8eXY3EQ1WJPZLNmhpd+qcQXvB71OZ6ZzMXN+2rkkMiMFp5HbcU3xO4gyHk9oTg
	 PfrIkNjEJlueSzTT6WBym1VwoVGyD/eeniFm1RBVELwCWJ1rgDol6M3V/tXUlQVSkU
	 ySoAAkepvo4Mat7AdzS6U5PY8dk965GJAVVqTELazqZZifkitWUojJVE8szmCiB6Lp
	 ouC987DuACaIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F43280DAC;
	Thu, 24 Dec 2026 14:04:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 65E0875
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 54F36403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wQ6m0h4p2fL4 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7CC7B40604
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ODoCmH28
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CC7B40604
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQSxOobdiOfWgjQSxA8VE; Thu, 24 Dec 2026 15:04:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121053; bh=W5/MOa83xSQXnpYBm+4NABlPf8Mq2JYPp8UlbTiIZmw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ODoCmH28lzpHKVv6GEqpKR1kdgVU/D2PVINvykKtiylShBYhuCxzGPME2ceADhLB0
 rf0MaIohIAMge+qMDFwvWOctQtBb8/VOI0y+6iETAOUTLSsx6KSqvVyqJQKqDc7OIS
 mLPjzDST/BvTlZJCDPgvhg9TMdHOcDAsiKxU1HGxx2U+ej/ggAwMGAVW7viSWL6NNr
 BYDduDnMHQOja8i2iaXBOMF2Ps3Eq70OvQ2wGBcfaS5FqeNsp68bpXRjMxzFnBiHOP
 vBab4Xu7itBaJrnn+gr9Vm8ZU7Ln/FQhsB5w0TGiFxMSVaHJtNVgnUjXvqiNZ6T283
 3yKh7MWqpi8Uw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241112-extract-fw_fdt_path-v2-1-0239de112994@bootlin.com>
References: <20241112-extract-fw_fdt_path-v2-1-0239de112994@bootlin.com>
Message-ID: <179812105292.3799525.1992785179622210721@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGB9ewpP1F9CpKA9VWV0e25PqtzUHqz5RiXPaIP7L6heMKwi0Si9qYTjoFsH4XohqUtgSyTqo/DEWqOa/op7qCxWlCkAlWPYe62FRXt6Kk6/d0t20YGj
 Jyrwy7NbjnhDTWbhMxXD45elFfAQS/ydomFHa+3XRFBSUXIjgLp5ERyNFuvamgsG2dcf1HtYU5K6ISXe+WcZFfBkLl/RcIbwbqdKW1dnt/qZHhnoRXK3+oEn
 mtPKyk/od7NvA8XQwk/e+52AE7cAPKle81bFm3g1qsTOANAMQWBKsErCvLOeONY4
Subject: Re: [Buildroot] [PATCH v2] boot/opensbi: remove dependency on
 fw_payload to pass FW_FDT_PATH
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +	depends on BR2_TARGET_UBOOT

With generic riscv64 and no payload I got u-boot.dtb in FW_FDT_PATH as
intended. I could also enable UBOOT_NEEDS_OPENSBI. In that case
printvars showed uboot depending on opensbi and opensbi depending on
uboot. I tested adding this line to BR2_TARGET_OPENSBI_FW_FDT_PATH.

    depends on !BR2_TARGET_UBOOT_NEEDS_OPENSBI

With the guard, olddefconfig dropped FW_FDT_PATH when U-Boot needed
OpenSBI. In the other configuration UBOOT_FORMAT_DTB remained selected
and the make environment still contained FW_FDT_PATH without
FW_PAYLOAD_PATH. This can be folded in when applying.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
