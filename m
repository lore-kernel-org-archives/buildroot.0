Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD36606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RKO3PHeG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ijrBdIvV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF2DD60AD2;
	Tue, 22 Dec 2026 18:54:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ajtmkBY76A-W; Tue, 22 Dec 2026 18:54:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD18160AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965654;
	b=ZmleWBT2pyzi3PtFWb1sx7yGbI4xpp6ce+RnP218MIErZ2MsinYGK+QlVJk+g8bIBZFQ
	 UTVnz69rXuv7CtfqU/U5+JeHXXKgBBQmNEnmF7KFohd6PRNQ4f0mCAHrK+Y0/jd+aSBME
	 v2EczbMHLJOPrfXUdes5VpJ2bcR/gKN3K40Lir6o+g5t3Hl5YMnrZFW6I8SKc8n+J41Vu
	 aHKD/46T6mlWHUAxz/Vsd0tW9FFEBwVxDMpWpYvZhlzNtfHafbaWAqA6lsOAfXVxW6U3k
	 mcrjNoDvlymW9dhdgFXyDim4cqZmTQwzDjhcudWTY+2lG9iqL5v1k9pY2uOGJYzuK+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=J45a5K2J0s5Zz77AD+xNTPp/crhoOUJGJYVi0GayAAA=;
	b=OZLiwSq0IVuK8Vslvwl9qEN21HgfuJu88ozbA+A4KlmoTalfemzMPD8BZhuLeL34hqua
	 rKTM8oQFzlmHWW56BTxcpXzPfi6swKCFcUSCDh/rwUikUPcot9AT/fJ2yRobIc/wVG960
	 2DVjqZsemUzOWjOGq/rTcXp/Kde0D1i4ynVR9rlV+yUMWazOA1JlBRE2CPjuM/wZT1mDz
	 tT5Ch/FWq9/a6tawjkYuWC27ylD84DMKhLdcp8f/YSh1Z1kNxTPJr8skuKF42AZ4LaiRg
	 Je/JnDQc/i6BJD4qbPJsPD3wNyQNpVJi3JIXl6384CGrwaygIXeDHxQ0ndjcnhXr6Ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ijrBdIvV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965654;
	bh=J45a5K2J0s5Zz77AD+xNTPp/crhoOUJGJYVi0GayAAA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RKO3PHeGpbVa5eKo10WzW+MCf0ix3PQcg6ig/MyqUfYlSuqGE3RUg/Sb+vPIK59q9
	 M/GCel2wQxSdFsgltF0SPtXBpFzAvcyUa2bmiraCMEHoJyF7ZP9yeZQJJc0LUUWCbO
	 CUxFQS2oQzAtXTDoA2A57TFDaY+VylT7IMFQ3hTJu/O6NWQhWM5Z17I6XzVRyJiHzK
	 BXrk506Cc0YPxSbozCCgnH2gEdYlGtzfZSNAyhPougGpTrUhh7tX8DlFv6UQOfB2yl
	 TXk7o9y6XSxQZdFzoL/c1tY40sqxh58zadJAVCtVH7pPv1OEYSnL2GYG4JIvKYPOnI
	 ibGfsmYwXhXAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD18160AA8;
	Tue, 22 Dec 2026 18:54:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D39D3B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1CBF260A7D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XQphvssIdwZo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFEB660A45
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ijrBdIvV
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFEB660A45
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4zuxQnIqW4Wdg4zuxeVoY; Tue, 22 Dec 2026 19:54:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965646; bh=2V1FFJhnIm143oQPsq3bkddbmMYgFDQwQiRroSWiBpk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ijrBdIvVG0ViG3DvOFkObPgNuNQ+2nSlrEgonBQSX215Iql4weHZEtR939tIyN3vR
 RxI5zKaX9/cx63uj6M4i/XVUZjz8CJBtuImHKNoKID65yMCYFCXhNDFyPh9zzjzmrh
 AAtEpc+c1Cwg6DI6oKGc1lH4RIg8y6bB4gVvY3dm7bGgpG00nhIoVl8xgTH3s9KIo2
 8RQteLVDcUK4il5IEGFPhomsEZzbica1Gwy7CMgVJrdsToFqII2+NqGzkebQ5PZcxg
 KaHbI0jApkx4VBK1f7mvuMmcv8Y0Ary/N3i4AvigQfcQGam2jwMWYcCyMj4Omd8LCH
 J0dirERt1iUJg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: wbx@openadk.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:05 +0100
Message-ID: <179796563063.3605261.976522228330937660@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aYM3-YJ9EDSSoiQx@waldemar-brodkorb.de>
References: <aYM3-YJ9EDSSoiQx@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNT1WQMuoPQ+4eU19xjYjtU01UwwU25lqrGc5HyN9RuXmKutYhE9Fse5Cb25bT7+Yn1OH1KjXhRZWDQWWZdrphM0dL2hzAXWcFtZXC/2rO6sXw2sjhHL
 8CTRGqF2uijiYtcdf/xRoyJi9ZWZTMcJCPXxc2SBrY5/V1cNPI5bVrDGTat2UKWxatXUQK1F5+1KxuqPrzp/oxUjW8fnEol72c/LQMcLp/tfZxDRtkhJejVC
 hFjPCctTHDyMF/X2wZj8lA==
Subject: Re: [Buildroot] [PATCH v3 1/5] package/libaom: new package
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

Hi Waldemar,

> +LIBAOM_DEPENDENCIES = host-nasm

On ARMv7 glibc with NEON disabled, disflow_neon.c failed to compile. GCC
reported "target specific option mismatch" for vst1q_u8. Could you set
ENABLE_NEON=OFF for ARM targets without NEON and limit host-nasm to x86
builds?

> +$(eval $(cmake-package))

On x86-64 musl, apps/aomenc.c also failed with implicit declarations of
fseeko and ftello. Do we need the encoder tools here? I got the ARMv7
build to pass with ENABLE_NEON, ENABLE_TOOLS, ENABLE_EXAMPLES and
ENABLE_TESTS all set to OFF. Please also wrap the help text flagged by
check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
