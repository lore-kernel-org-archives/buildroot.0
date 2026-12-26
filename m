Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8E8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RA8/jTnX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XBnTEa+w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF5B380C70;
	Sat, 26 Dec 2026 15:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SXB0W4kS8d4W; Sat, 26 Dec 2026 15:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E895C80C5D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299820;
	b=kkGMdOF7yy97gDSKb4kCa/4FXW1U1if4QEFAOY1b+N8DUzQojBDFsCnrJd5vmxAgV2Za
	 GmIbeG7wADMfzQdGt9hsTNLnWh6dsGJo5hO6ZecwImjrnEXg9rKNF3Z8JeXlxyDuFPl65
	 r0hptOJISLYxfJcR9PcYIeVGR0Xcgcl7olyGCxvJOj9GFuiT9jRqSv5CztsC9AK8UUqSf
	 IA5bjxr9228TWvIRAFaGbRYn6eIULVzETwfLLR6JmYGkPfpPonkSIuK1AXQPJp/dOxwK5
	 h1k25trh3qIiVhL3SyFU8+7FWZvEvjGuYncKIrY9edv6aPpw6XkeGZK2c9A2T+Wr+Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MGPKYGMI0GmoO/l5udnt48/O+OtU4jeVS0lrg0cGUFo=;
	b=OfQ0y+Wke1TOa1Np9wXcn9vSqtObDvyj6XLBzofFxQE5L7WbimDEmTQep5n2WVAeh876
	 0DRDEqA9bq6wk2wl+cA03JfgB4AdFKdfyYAPhGc2NfEwFvcCpu+hDuOZiho3FXcLtzSbh
	 aB8UgdXgludxMMqHqvqSowXd9HJgCNgnyEXgOQILP5p1q9YbwL2dYyZ2o5MKmdwlgTstI
	 etuOkjjG1KsGx7MUB2ngjNZ18KCKHx1Zf95gp6KqqVCJpuuhvi1py8TYYS6Uz4McENH/E
	 4y8Eihj4qLNdAYMOvHpwWx8NWm1V7SmsM4qudE/cJ1aVoAzDbf+/w7JTuf8ZP5m9qlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299820;
	bh=MGPKYGMI0GmoO/l5udnt48/O+OtU4jeVS0lrg0cGUFo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RA8/jTnXLUnPx1T0MGKSds2qsp6OtlogRhP+pHkERP1/993efLgAIlErp/qOy/fAr
	 Y1zdn6xEzXaw6vPInFuEeI3J48BDPx3UM9vdHRxqnOrtgw5Vm64S8Vh62aD5wJUsid
	 wLDHx2pxNz8gmtU7Lgu6hYJW+kAIVchFvtXa8RK4NuDT01cgfa8OvF7Y/2iUyk2j7J
	 JkC/jXkNG84xJJYSX20VeLNWyC0VDNnQlrsKrc+zVtgiy1XovZmHLY2YsytRYg1wxn
	 Uq+grVTVM4qd2p0hYUX8lvPs6tkb1OiNnEU1FW5SdZ7Qd9gIuZcdupvvb2oUSQderd
	 rW88pDVFnc95A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E895C80C5D;
	Sat, 26 Dec 2026 15:43:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8982949D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C40B40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dvzGVQXb4w3e for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3308E400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XBnTEa+w
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3308E400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:35 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTvfxG93PbYILhTvhxhHvf; Sat, 26 Dec 2026 16:43:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299813; bh=y9AmOfog8CDwOtoeQn1ykTchor+0XbwG8TgtB2IEuN4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XBnTEa+wu+oK0Fu7ZnVXeTsbFt8OVfiDDuOG6tQKBZcqHULTTLWDwMDeFqfGUH84g
 GQBsjtz3OmOcQVxsnDToK1p2qURYCVn6bbjqgHK4iJ+Jq/oFMYerT6Fu9b0k2NQ/Jj
 tfuddHOoDtcwQt7lSFTb7bpbH4ZAlzOTvEVBX1yAycI6NWKDfrgg/yJPtMOWie+/Cx
 +p2oJTqKNtmKZEKGTWlYPDfVrDPnt/GbTXHARF9YVFvScIlFp8p5yE36JfNKu2geMQ
 rctdqxa2JdO7mBr3NAsDA1ChznOtQxesAzmd5teJuCgxGzxdIlnXfRhyM262Ht0h2A
 nI6nZO8t6cfFA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com,
 flaniel@linux.microsoft.com
In-Reply-To: <20261102085425.2117520-2-angelo.compagnucci@gmail.com>
References: <20261030152434.3738285-1-angelo.compagnucci@gmail.com>
 <20261102085425.2117520-1-angelo.compagnucci@gmail.com>
 <20261102085425.2117520-2-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:43:33 +0100
Message-ID: <179829981354.3125045.10626610778757432150@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGPgaku9vXOTJtzqHSJrTdMi6sK0s8xaNFe8SyUTAJC3NElntAZmHslE9HR+FIIKOdqnjDV09vwcfpScwWlSdalatDmJCfvCBxTgeQn2HNVL8DAuIXpE
 Q+L2H9bFRWKkVtzIP+cvNYmp0uZOUfhMqNSUX5PPodAddWrMXlrCljsR7R+zVydeIgezBrWYf4key8rP9sZNxwWWUsHBxvQ01SLoRWOBLH7erDJscHxnX2vR
 kqbVHCbt515x2P/L+Z6Vk+FlNKjQ13YLzk+SAkIOnAXRrMARN+0Xq7LQI5ZQBPZPW2ZOYmVBh3+QT8uzbciqw3nNsa/jt4GJPeXjxx+QSKN9xkov55kNKVBF
 M8FSi7E2L95r3vjDZUWJnKc8jynP7A==
Subject: Re: [Buildroot] [PATCH v2 1/2] package/falcosecurity-libs: bump to
 version 0.21.0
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

Hi Angelo,

> +FALCOSECURITY_LIBS_VERSION = 0.21.0

I tried the configure make fragment with ARCH=riscv and
CROSS_COMPILE=riscv64-linux-. A stub build.sh saw neither variable
before the change and both afterwards. With neither supplied they stayed
unset, which lets Kbuild pick its own defaults. As 0.29.3 cannot build
with these libs, can we combine the two bumps so a checkout between them
still builds sysdig?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
