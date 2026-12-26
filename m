Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9DC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I1nQhIfH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EuYVnHVe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A64080A5A;
	Sat, 26 Dec 2026 14:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLZIOvn-KvYm; Sat, 26 Dec 2026 14:07:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A77481026
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294047;
	b=LbxxFFat8cWRKs4M/iVDDTrmfbdElt56xm4sxWSGtWAdnuId8WD937ujNpG9WJckisZO
	 n+IU9X36SakloyomH3jxn6Sc2WihlCOZJV9TTAManH9iGRJxYOpiC8+wTK1X8dXNEoL4j
	 9vDTrahEkRKu5ov6okUzL54XT75bW0FvsufvFNZpJbFFcbtRJ3Zh1JDamVHerYS0rvRJe
	 m1xI1pyMchMN7Z5TkWw5WUz9lxx0SNT8TXN3E/JkSKxDH34h9QD5A9aaEhsxE7CX2rYdi
	 wFxETH1O2ViHMFND3rwU7MSJ+WC8N+Onn2iUiSK222kFQOQOrTl/sUaOfjom4Yv73JA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CijQRbj6I0pDQ9GZ9ARqieea1E26MvzKUKI3iavBqp8=;
	b=huiOLMwjU9Qd08jcqJ5hAmwiFW2TooAOGK8bTpor02uRxVfalWY618cwf4F3YvYNVICT
	 cVmQRytzp4drtiyVMQyP5XfoE4AApe8P3cbGPlj9l+B3Burf6xKZkCaP8b6GAPlwEbJpL
	 TCwXFfBC422gJuSeodS3lwERHBQ5A8CTs4h28lF7QYidbtZEM0T0MvqWaPDt+Y8NaqYXV
	 ir4VtpunzZJocsYwJ9/wxYMfUQYRY5UwecYw2oVfqSMI5wsJCW41oN8Pqoe7Gy2R6q1Ra
	 QJ/kovETRr3WByq3ufLVmkAqLCo3Og95PZuDqo2qTmpwqOZ5lBffnRBguG34O7bGIMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EuYVnHVe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294047;
	bh=CijQRbj6I0pDQ9GZ9ARqieea1E26MvzKUKI3iavBqp8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I1nQhIfHh4oQIrNLOdEtIrhxBd1fsuVnohIuzMymSyvsPKp2oeW13ZsoSHfmBczP+
	 XuBUQdEkwtDTJhsI4+tTpbx/nYp0xaJLiqP3Ai6qzZ7t+xwRi1g0OVJSHqHGIe+bqc
	 s7QZqaHBRiYz4dF4VE7Bzxp71khzIF84w2RB7+7dqIjfbNYIt9dfMatydzqrTD0tkh
	 vRRNpvapgtzCZs4V9UXtnW+oruz38J6yKWCc9SjUtXhCbmw98kxp10EOfmmUm3YiiY
	 5ZzBhyz1RCoZO5H074AjD3oz11zhXXJgleI1SFLWDCIfZLjrtpJj+ULOQtBhgJR2+m
	 RVYB8F/n5LYpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A77481026;
	Sat, 26 Dec 2026 14:07:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C22741A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A85EE8074B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sh0d49ksVLi6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B08818096A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EuYVnHVe
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B08818096A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQYx7X9Gct6mhSQcxIJhU; Sat, 26 Dec 2026 15:07:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294042; bh=D4e8W22bX9vxvqrbLtsYKQ1GsBtt5eN6EYdR/o1V8Aw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EuYVnHVeIujAv2S4ucrFsGLhWlTTipN1der7cI6yjIZefVDIbqz4wR0xgs9/0nRbV
 dBTHsbnuGskIXOVYQR5lbfK1tC/Cllfj2acsN/s+gS9bf6o7ghtPJeO9S6vhNjebqV
 1lOWdkcnAMazSM/Vv0Bvp5klkx0rFkcpwBKUastM2Pn6ZD0FlSyWdx3YSRH/J1Ydaq
 qr1yQbVkaq9qghD5Gj0/vliaTYlF2zSL/q7RbwH50O2NPt0tm3HmF1U4C8jaoQ2DoJ
 ynEg8Vc4jqwg1JLhwPQQqw2htUhbredacKRsv0QH9MC7inJ6muFk2ugYXkHKN8tF2b
 n1GAGKanE8Z1w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261103084504.3957155-1-yegorslists@googlemail.com>
References: <20261103084504.3957155-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:07:22 +0100
Message-ID: <179829404234.3112765.14170943252425116065@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAEMs9vRrzjA+jOfY6kOQaEHvOEuYi94WNTcFtuPmYiRZdxj0cGK8oPgKMUiqRFU5T6JJZRvUdVC7XrHVTotVShqca5dmhwXwrsGA4EQPOMrqR64q7Sw
 DNmBGQsVFXirO2P+kaFBpX+Ud0CnjU7o601UKG+ranABa9qEE73NNeqXZ46JXeDLWurcs869bzpRUPOD2fGeCoAGk1CucoSAA/CxnNUGNBNrqCBECY9p1tae
 5pXZv+1zourmrKJUW94crbZRGik+9rGYLE0OTzf5WkM=
Subject: Re: [Buildroot] [PATCH] package/python-netifaces: remove package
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

Hi Yegor,

> +config BR2_PACKAGE_PYTHON_NETIFACES

I tested an existing Python 3 configuration with netifaces enabled. The
legacy check catches it after the removal and I found no in-tree
selector that still needs it. The two alternatives in the help text have
different APIs. I'd make that explicit so users know they also have to
update their Python code.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
