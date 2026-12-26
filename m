Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D904606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d5wPv5jM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kTELbcaX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AE9A80FF8;
	Sat, 26 Dec 2026 14:07:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZBHPqS6uBVe; Sat, 26 Dec 2026 14:07:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 409F280E44
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294024;
	b=eUdmUpu0jvG8ayX/gSKMCy0CB32f21DCt2bvFGmeqtbzi/VGM7zw2r2fLZY1+483T+pw
	 svxNcf6/tHH4ijAYPubLrfxaQP8NKsoyHFGOrGmnnGfAx9T7FYk+/C9fPnol1rbVUqy30
	 /RD9aPDMokrFSM/yw6TMXriFHSA0H6fY38Babt46pHV6OFdkrF9xbZ+v8G5HzDdRuzFhH
	 YRK6EVjRmyynFz/JsqpxhojQR+suAhT5ctXJclWBSGTIVOrfiZ2MtKVFXHMe0E8ZBO2+D
	 cRjPSMa0iRAGj4cQhb0pxbUnkx3uyuBmnbbgAdy+DX0+eDT9pSqgOuhAJhiGBMLXjWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=HK1kaAaqki5M/SdTRnT+fqJBZ1g0A9f/jAntuplhnqw=;
	b=UrXJgNr0SW5MafpAVGeei18/F1Y4JVYAf7i9+fqMXaPY/qF6ghcQPJ9pAcI1xyDhrJu7
	 oVizZJKQ43zFFzxfXqY7kPctTNj2i2J13T6ttJY2WNh7PjpWfQTDhIQKvdws5nncEWAB5
	 nAjdQBiX0T+z5gY+k7+E20OsrQoVT81FbZmqQq+iLbeW6uZz1k7oMylv3FM3GI4NdK/kA
	 pef5DTghzPPPwwtPkSyt0/FvKPAbrgvIUWcpEox2FqDhqe0c4lpoUjzvwZu6o3BIeHF5n
	 8dVugZKIuAgwYH7ePXWMlNfFP+Gc9YpLpR80RmptDYaKoFOEdxImfMAiLzu8B04OdkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294024;
	bh=HK1kaAaqki5M/SdTRnT+fqJBZ1g0A9f/jAntuplhnqw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d5wPv5jMts5qLZaVI5OOg6Hk9azY1V97y4ZKY6GxzSIxmilvei/aWHxjHU+WtCn9J
	 pw2SwfFZ8kc1AGghULgqXMRymSt8TzcT48v2Dq4bpzjZ/Kl75qOqw8+JGX3ZJLrMAT
	 W5mGVv3OHUqjf9Zc8D4sx33pIKEorBM7YxOS20GbtI4V8/LGNMZY1W+bqrbyC6GdSZ
	 PLNK2u4n1UNjkb4+Z/cfhkF8HldeckGKp3r15wqMTBJZDTq5yrupzoIwb9Fq8YnDKp
	 sW0ciaDjfNZIPNFs/kaNJSDK4xnes2Z3itWpLGkXPgNaXVfcOqM/js4zaZ3kG1Tk+r
	 lxv0aEXZepjPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 409F280E44;
	Sat, 26 Dec 2026 14:07:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C4FF12A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ABC1E60606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpNLVhOJZGws for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6E1EF60602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kTELbcaX
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6E1EF60602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQ9x7Wvact6mhSQExIJbR; Sat, 26 Dec 2026 15:06:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294018; bh=uwMbORtbJuxP94EArdoiRqqIMvZH3b9awUIVwFAaaH8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kTELbcaX6ZiJ6gG0uXDUFRd8tgXmckGf/3rWYZCwNKOJtop3BNSU21OmVXYf3iFJ8
 uIYPRwvIkpb04iuqDoTHpRRkSEH3UcuKEXwMREBqtpd6yzzDA66D3a9JVbTonGZO3e
 S239i27FjEg5fLt4nJQruVur/ivUX10RhfdoYKnz4A9p+yhHqHstYg4FyTcggLCNP6
 sVYUSg9nvGFAY7UZQ8m26hhGMgcKvsANANBG3o5Qa6ADiwby6wjUyR2H5jQtCnPkJ9
 7bg+5hqCjr0xp/MQ7ppgOXRpqxIJla9/4s31uJusfUuuNt/d/4TPosnIIlguYVkxNW
 r/PvSxaazfR2A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-24-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-24-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:58 +0100
Message-ID: <179829401805.3112765.15786275978780980936@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLulQfkBRBcDJQHK6WEor9C+VF95/uUefX5GLkrObESb+PsmvTOP83tH8Vcewg7/llflOm7prSYOmmElUeAP5t1945uTlzfyb7y8TfkQCfDaIBfl1rrH
 iWCU2zBgQL9C/BojZ+aQ8fWQYE9rl2ztVOV30BG249M6Hr6Rb9GH5tc/c/xIBCnuEP7qYtfMKG/84GeOFZxUBTv7XeBvBnEhl2IuYxmG3FFpgni4Hiil1Y00
 eFLKOCMO0pSEE6YyuiZcSL1vh6wqBzcPwIUJA5HGpkRwV0jAlaq7dj5S+fYK+Fnz
Subject: Re: [Buildroot] [PATCH v2 23/23] docs/manual: document out-of-tree
 package builds and the new srcdir variables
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

Hi Florian,

> +tree files (+BR2_LINUX_KERNEL_CUSTOM_DTS_PATH+) are used, or when

The implementation also creates the shadow when
BR2_LINUX_KERNEL_CUSTOM_DTS_DIR alone is set. I tried that with a kernel
override and LINUX_SRCDIR pointed at build/linux-custom-src. I'd name
both options here so users copying a directory know why the build uses a
shadow.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
