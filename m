Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC90606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C3ju7z7z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iXxr9KjP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BAEE40B5D;
	Wed, 23 Dec 2026 08:56:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id elGon0tLhjBu; Wed, 23 Dec 2026 08:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42D5440B3B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016182;
	b=VgLCl4hYxb7BcyB2inWFOh1uq0QruzJsxO2Iq3Bh7y8hF6Ng4pew0CYfZsYOl9OVWMX8
	 QD0m0HSz4NRyTnuWyNbSU/cH+XwxjrCwVUnaOt1x14tS7CxVod5fR7FaYSUK5Pyek/zwY
	 XXdCphX5l0RFGtWeV4G7OGKPst1lt8eX22jcpQPTIjw6BhZIxD1aeWjtORFzzfwtzD1kv
	 xskiqJWfrezT7inxgfPIKOYLoQLXUPGVzC2Uy+uI1n7cLFUwlzq9YJavD8pT8024jdwId
	 OJWUUTE4pQGAG/4xV7FblyDCqF/0kbNWxqaBU9Dz1ucztlEJFVF3l9t3opIcW29PT+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016182;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MOrFg3tdpp8JRNYoV1ZrWcQIcQLNAZ5bsX9hdpyIHWM=;
	b=lI1p8/Ix4bT/oURm+lj9TgP1Ba4JhPvJpuZCNDGfGUq6RsGPQ8PpSWf61k2XaoJE1wo4
	 7npTy+mXvbui4dwblsns/gig6JBV2Q5gb6ARSOK6xCb+i+qulK7Iwa7ScRt7vG6kroGZw
	 uFQ+mqsOHoXxb22BwIQQbYsf/odye1yS3AOUiQcv9K8DCAoN64Y3iOyxbcVv2xzkiDJ9F
	 iSZpgJs0LhPieTzSC4qPefbjT/hQG5zf5IBXF5lfFJtnR+AAhrpO3AXl8yCJ3ZCNYWhCw
	 9nRXPRY+cz7Uwy940qnOFf6HLOrbmzfrThokprr0k1VbBZVsFFR/t0duMiFNMBN4xfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016182;
	bh=MOrFg3tdpp8JRNYoV1ZrWcQIcQLNAZ5bsX9hdpyIHWM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C3ju7z7zrDhNYBs9D4ViYrAzop0pVGiszoyP9BbfGA18GiuJGma88TZqzAyYjDeRS
	 gPko8MW88JiY/zmeyYWWdnhIjf/CnSj3FhiVHF7w4iU6mcA23GuF1oi5hPL3eX+rtb
	 UeBcfog8KkR//CA7/4bJ3KD3kiLAb09x0zJhpBM0b+g0ddyJ8uoC7SYVAV5N6vCAYj
	 RkfyCOxxsAzApp/up01b5W5pYPeiYUNm73PVFznN1HMkm5PUP46u+tZ+XOO9YJIkvU
	 h84Xo2ROjitc53SuTW1JtTwFuxYV2mXJGFnkY5QPHRZQSolpEjRIpIjnkmlB1WnD/4
	 5z6q68Nu3DWsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42D5440B3B;
	Wed, 23 Dec 2026 08:56:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE3102F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC150402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i7cIYgbRYeMN for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CB7D402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=iXxr9KjP
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CB7D402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8wx4XKc6VShgI8wxh8eo; Wed, 23 Dec 2026 09:56:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016178; bh=RV4KDnmnDkPj7yoXQ8zjcU+HOxByBbiYGIOZPSjRXsE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=iXxr9KjP/gGdoAYi99m8tRnd5uSLFXv4YqV/BdeImhoasw4XmPPJLOqQlujorwCfI
 v/PrOCjossfTvuNCToR2HcvgA4mbJhXUVsRRmSEMxEkl9IoC2bZ+6+WYPdoxk/U62O
 p8y4QQRiQb0ob7gfkvIW2pxWeStfc3Eu5pNBhMzbRP/KnUpQ3GeY/ZRXHJf0AdJO9N
 6LHEYQ6Yu+FI2phDB7x8Idz5ryMpEiAq4TEZg75Sgqo8lJ4cKEkLtQsxTsYnZ4manr
 lZxx6/T3BrOz+Xl8/QmNUEekn6IxX4Sk2YMHCJoE0darprJItZOmjX4uy+F2LjT1WA
 HwxxIRMyS/XQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:18 +0100
Message-ID: <179801602308.3730859.3990135166450254702@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-7-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-7-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPaxoz8dfo3j9CCfai3kQ3HjSMELrcnu5Xi0eCoa6FbbCEUkMLY5uCIMLLZScVVyFX6Qi0Hcbpg8m0tlf+YtSZDJv9TP1cXxbmeIrhqqr1WQRdeUyzni
 7ychrTAE7U/9u9Fpezh/HuK+FPTLjyZDzB91dQkZOr3i1Jty18+0sMllKRhKdFq9eoJXrwwF+C0n5JecHPhB9wpu8T+dhK1rx4mOkrKc8KDX6qXBu5ACTn/Y
 DRxfiMFCan5BlOoHdA7/ao+yFUU0/ltbihr9sfXnK18=
Subject: Re: [Buildroot] [PATCH v2 6/8] package/gdb: link libstdc++ and
 libgcc statically on m68k ColdFire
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

> +GDB_LDFLAGS += -static-libstdc++ -static-libgcc

I checked the generated flags for 54418. GDB_LDFLAGS retains -latomic
and appends both static runtime options. On 68040 the flags were
unchanged.

> references. The flags are appended to TARGET_LDFLAGS rather than
> overwriting LDFLAGS.

Please say GDB_LDFLAGS here. The patch correctly limits this to GDB.
Could you include the resulting DT_NEEDED entries from a shared 54418
build to document the link result?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
