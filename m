Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A08606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YGetKwzr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Aad05yah
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB4D040A80;
	Wed, 23 Dec 2026 14:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNNMbE0AWz2x; Wed, 23 Dec 2026 14:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC78640B0A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035009;
	b=d0/EIp1Gyc2vtdcmJiePSeDD26xIHJlvKtvi6jvqwYdZT7wwQbThsCY2YvMIxJaPC2WI
	 cGt392cRXvR3RUoAQAGHRfK1K2UxQCkkErf+ktXdVo8BIKel7PJ8ieImCFBsHD5bn8gVu
	 z0FhjPSNlyRnozxHKFefVaGB+a6P8XM5jkDneSMtZTBcJ4ZTP7HXLI/9Xq4j1BeKgP02D
	 48ucHYhPxhShBXpkY3xdPRyfqxYNI/BXNt6gcnsPWcSvnfMlrWgnuGXYhf/wUXW8KpziT
	 OiVyKnA3dztVuIOnRDLUR06gIYmNubvx/X/gu0OVMcJSKd1spRgkEjoQDFS4G2GcIxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ckmihxpZs3s1i/B0x5wINXl46/E7F5ycUo4muwvysXw=;
	b=MQKqa2+VoKnSQYENoCmO49f5oeiZRkbXrJq4+c+LMjmhrRGZJdNsWtlWKJI0dTIOmpra
	 JeqzfJ8XGFgG7izT6Uta+y83cr16zB6fUB1LyqOzqproZlaYZHugchRpOoOszuqnRZzEz
	 2jvaifEkZgDPs85YFz+7g/zFaT/4qsfAUaKA+jsLY/gBhh78Deth1gcmTc72iio1aUQRi
	 x9nKou+pbKRjy8agIMQ15qqJDPBQoUoVMIwlFl78O0YvNxOVWLH5Xb6Gx4MVRJLbyOBX+
	 MbTe1piES0e0XcJWWjbWhdPy9EMpn+gkMuMElI1AAwWfqE0T3fiBhWzp9sD+FGqO0ag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035009;
	bh=ckmihxpZs3s1i/B0x5wINXl46/E7F5ycUo4muwvysXw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YGetKwzrfrlTBCrTW2oGj9b2mizbfU9I2xtGSrVa0UQJHui0i4n105RY5hsujQ4Ib
	 hwYM4REWjYtbvL0O+JsBFrdjdjFvPhCkWX8C1CbGx5OJm3G+Pvc64gwErUYgLpMGwc
	 mnC1efK6DzbsKe4M5yXlx7rsqAsRT/yr39wNKZKm6RU6oqHc4qSneb5TDd2uKot+ID
	 OOw5NBqUSBFPk7mhuTABQjYSq177XXi26oPi5AhYhiSDKdYKCV8g3pFW8BUpbuZrrt
	 OHK909vDomMwWG/KzEwAW3pnukjJG3Qdgm6dAeGnCvZi6FF84xqbz3r3oDUaHdkvvW
	 cDW9waHz0vdXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC78640B0A;
	Wed, 23 Dec 2026 14:10:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE079D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CFABC403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nmdrOeXTkj9T for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 38C76403D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Aad05yah
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 38C76403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:06 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2axWjfeV5J9gN2axGk75; Wed, 23 Dec 2026 15:10:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035005; bh=HgY/ewx36g1f2VHczecKTGalj4HhAr3mYtsUFhfptIQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Aad05yahhcy86PrF0NQ9I8DmvHqczNn97zWhYWAoAegkyv2x+Y+ehzth4x0yhuptD
 NDKckICVSvhIcM81s4CFF58EX+7rKRjALqt6S7FSofP5xrVllv9TWrSNcyXVPFn46J
 gMB9lxcFIMzcqWymQhpUM9krl7z59F/2spa+CVe9eL3tI8nsl9lP0t8qh40FWXaFNE
 KgleZkzNW8Z5aMgTxk5TSLYmKYrtBAmHi8QQjWrkyRIH7QVL/X6ZxUP/Basqz66/zB
 4H0X+6wLx4CJ4+QSJkzYQuVfBIaCOZtyaPEBvuzcRFvRHyqaLAaLCJMM6nN7kyalGB
 pbUaSWodDjPqw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, "Yann E. MORIN" <yann.morin.1998@free.fr>,
 "Arnout Vandecappelle (Essensium/Mind)" <arnout@mind.be>
Date: Wed, 23 Dec 2026 15:10:04 +0100
Message-ID: <20261223141004.3535910-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260825214203.3708181-2-thomas.petazzoni@bootlin.com>
References: <20260825214203.3708181-1-thomas.petazzoni@bootlin.com>
 <20260825214203.3708181-2-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIVvk/gIOWD2maR4psXui4U7DU9Io8DArQNda46BeqgcgZaivWDIXMcr1eAumV0g6gM6eQb3rrTeqQhdeXD9QNt+B5USOEz1tI+4JkFATUWW1HA2n8fn
 PFpXH2tErUQRX03j96hPobSSbh4BHIIUI1kaSPEXwyij7k6ZWqa/fUHseCm/OEUoogANN1KAE8VypvbU2Pmxkv0VQKT8XkywskzBiDq8A5OYY/UvScToW5nM
 Y/DsL2YdFb0oMklLXn4omFYikf2ok5bFIpcUPJecOqIqIYgmjOG8DNoIDoaUUjpXo9uys5nFDl+BTWSDMo16Vz7xAgNg6rqGY0eGdMkF8Rs=
Subject: Re: [Buildroot] [PATCH v3 1/3] support/scripts/check-host-rpath:
 fix shellcheck issues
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

Hi Thomas,

> +    while read -r file; do

I ran ShellCheck on check-host-rpath after applying this patch alone.
The three SC2162 diagnostics are gone and the script passes without the
ignore entry.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
