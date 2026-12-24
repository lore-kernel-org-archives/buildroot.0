Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1506606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XUMMBM4N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mrpng/ge
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B4A560BBD;
	Thu, 24 Dec 2026 07:42:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cOjktDfIcgmA; Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BAEA460B92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098127;
	b=JZsBwzWMwFNwOqygzuASh8TQOUwzI5eyY8mEk6EnM5ODw3ZFdrOAMNliQUOTqbi0AAcy
	 zr+wuKIQnSQFuiBBWUd3vDbdhFtEmK1LNRHLzyfv+POy0Co8dlQKpn/aPHtYC4DK/T+kg
	 43UhEf1y0zTLj1dBjyOt5GaYhUhkw/4+ISPdDJfVxpI9Vc4fHozhcC/4P9e53s2tKEu1D
	 0sr0d1m6LwQBzO1z78X3Uysn9fJtDu/q1fND/U1nGszv2XgGB1ouoz24JySqm8UkQopD8
	 3QoCihH9SsQo1u56i8Kzpi8N6N1ov5YiUEEw2SeiVzammXGoX2hl9w0Tt99qwGuPEhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098127;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kxHEi8VTWMfz37tR6T6URX1YHxhOrmMJchG+FrHayxA=;
	b=cIJm9+0cLhqnZAGErzu8IRsfJ9Lkjw8q0KKVFudj2fJFl/3DWjyMM0q6kQ3KOrb0CDNb
	 +qIIEmKqI387aOcpu/luDpHTlt2xwb/O12xdn/SbuLHtDFgt9GUyOLrivxPwEjy9IPKHk
	 QQ0ypbBf2JPOCrHasrQx+WFizGMitD5ZbgxEPqIzxC56wewmE13hFgoJH4nxHBNDMnlKK
	 4PcJQ42EwlSdVbDBQMxErhLH7ukgouHOYowC9QLh9W5J8vStsn9IauP6uBaJsh4PTkLRz
	 zaIMMo3MONSEsUeNZbgCehFHLkacOvtMzm2CGFNUJ0qq+Mr1guRh+4QpxObuA/a+Ixw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098127;
	bh=kxHEi8VTWMfz37tR6T6URX1YHxhOrmMJchG+FrHayxA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XUMMBM4NSn7VA8gODJGIVcnI6V4nH+Qw3JhtEw2No3pZ/JIr/cfrBJZ1FvCMeLquJ
	 vEVoWmYldKt7Tuq1q+9I/ljGFxPB1Myh87lWzEWgpcd7O5SG47JeqwwlCcgKNZaTiB
	 AnbpWGWwzUb4eCiLThpuaFcsijsQwIVpk4o/nBkEXFobBraEdgxInS6OUnU+N6d6c0
	 9HxlEEMU1ct/ytSndDmoI9uFrMxBCRKvc2YC+TWnPlMOmrphKBI8y1AyI3D9qRj82z
	 Lxn84pKJ+KBSLglSmWIaU0jWeuDc1KdBDSrS5a/SCkhaE5embmqapt/6995S8Cjfcs
	 Lzelw4beQot1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAEA460B92;
	Thu, 24 Dec 2026 07:42:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BD2B2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 81F5A40C45
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tk9wE4BUm0vV for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6EF7C40C41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mrpng/ge
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6EF7C40C41
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:04 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdScxJ1x3iOfWgdScx6jSn; Thu, 24 Dec 2026 08:42:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098122; bh=Ews7GJX1SmqcG9SgrYSglvl+4BWrKMoPZemd6NO115o=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mrpng/geHuspX9O1RruCyiddUqYsB6xcKFQeM1NE1X7/jAZAag+xbe1H3uCxGjH59
 XwcFjSA+N30LfeHSWKCItJtLhgQnfMG1Y1wFQ6pfjtuEgQnLi6uf6Qpsr6/Pw+AVzg
 DCNwadRlHK7M5DvqGPSkbni6nfPH8o6VgkV3B1+NV5NJU0kuwST/h3DEwW0UCNrPxd
 T79Z+4Pub1iYEUrcLQfXtf2TK15SmmvZ8AuOYN4hdg9dEOXpuvP8yIz9UVZC4lOrxG
 56kFjPxyJGf/oC4i/SpKHllpgbPAnuErAxKQSlDClxkt3oiJRCUq1tquZ5skB/OCv8
 g+XbQ/DAldmTw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ricardo Martincoski <ricardo.martincoski@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230903163509.614740-3-ricardo.martincoski@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20230903163509.614740-3-ricardo.martincoski@gmail.com>
Message-ID: <179809812270.598798.16661633162022474715@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHZpe2ucakE6XTL4pLX/o+xUSXqKSF3Pvgm520Z52dcuI2SXxnIon+EnZkBNC+ruEtVUIFqIxvOZlKXQ3rjOcWe2gVNh9OmpDEaMQuIc53hEzVCctXHY
 ONqRY7LKh+Cs14wt7f+WaQHe3pA4ABSb2UOtfVdUmJN2tC1iWHgU//ltzZhzIKdcmNsgvFhSXZj55edxj/fDRerYDlQTTpKDbfdfNfmGxsyw9wm8AX3SJ2wN
 Oj1SMC/9Dt0LNYpq9dvRe7ijkgbCmKVDpVPkYlk4g8OmLaeMFVVLA5wARqOW6We9
Subject: Re: [Buildroot] [next v3 2/3] utils/check-package: support inline
 flags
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

Hi Ricardo,

> +        found = self.disable.findall(line_before)

I exercised this with a check named Demo and flags foo and bar. With '#
check-package Demo_foo Demo_bar', only bar became true. Demo_foo on its
own worked. The greedy prefix consumes the earlier match. Please parse
the directive once and then iterate over its tokens, or reject multiple
flags explicitly. A test with two flags on the same line would catch
this.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
