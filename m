Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A47A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hRBeEPVW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pn4XCVXL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 393EF40642;
	Sat, 26 Dec 2026 14:09:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jw9O27G7o6Hv; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 59EEA40B08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294147;
	b=PKjtU02NazVKv1RrdjIc+SFgk1Qc1B773jnn3YSs3QJB58msCqpxQ6tFB02UCQ8/I5w2
	 qu1PS9qBcH7F0h6NW4AeNQyEnHoOwh2geL8YH38taa9qERJob+XTGjq1rCpVZffNDVdW3
	 sErow/9gMSdNM8oEyoThqf3cQjwoHcVdEgtmrsQDmeSpFN4YNWEqHCE12fOETuHYi6z4G
	 p9HI5iDxW2KzKC1QPpQpsrYhjiV193YYaX/yw4gkrO9dtFsymE4yxw65cGngXUBD7IIPC
	 /Uh1jKWRQsGrtbuD8oSDXE2hfGOgC4yR+SisTQbW3TKXWY2eclaX5yO6W8pSH+N1LlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ksEip4cNUvZiUocEQ7OUR/t7G0dokX8mqVevAS86BDQ=;
	b=V7mxQwvD+KvSkyvLkZG3LlQzDUdlur4AocRcrxQI5rfaeByAZl08sopsRG80eu7luTyY
	 EUIhBdT15IAlpG1dfXyy6hMeWP7aSxLGQqxh/1V2x1u8Q3ZhIzT5PqkPx3BuwF04ZwaHO
	 ltxcb3f5X3fAsLbVVAtoOqFZcB0ZXR18W3XoEBLM1cn+4+2mI1snxAmWu1H7lW71G9PRr
	 XKIG17si/3UqUDDDoHERdnx2X/5Cf4XK59GdyFd2sdB42sG6b14swHi1QW7xqGCBv+FlO
	 bASUB/3W0lNtZtt5obhDeA2UsymTzW62jHl8L/m1az344gSnifJjeumO4K16guY6N9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Pn4XCVXL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294147;
	bh=ksEip4cNUvZiUocEQ7OUR/t7G0dokX8mqVevAS86BDQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hRBeEPVWwc39I7cVb9uIk9m3eFCEV/HM3MKyp9gwqumMiG+mCrBt3Qp4j8wKNxe6+
	 bZe2MNrJ+sPwhcMW3sAQidN3t+8/NvNMFPrw6Zy5Xx+fTv5sOWUQXPlM4yfD70qgV6
	 GGiKNNuJGDxgbUxi5Kz+5BRIMDPO0r8xpI5PmimpPGEYD6QkKqzvWxJbhtTys4t0bu
	 OiD/5LfXSVmYl+WPdUlVL2K4rRTt5MN++8Ug/gvo1v/GA4D5xaqZcYDM5Uvi492KjF
	 XiTPckmBd5aaIVb1MF0NjNpelWUKBRG9nHSSSVY41+2HeVpHXU+3EYSAMViraMrgNJ
	 IyfTOlz3nPGqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59EEA40B08;
	Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 294A12A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1AE4740B0E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTpRARhc1030 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:09:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F276E40642
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Pn4XCVXL
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F276E40642
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:04 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSSCxFVxFbYILhSSExh2l6; Sat, 26 Dec 2026 15:09:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294142; bh=5ngDssSegrBE/QFp2LqoG217IcAdAgggp0uKdh5m/LA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Pn4XCVXLk4koGCwBI3qU3eDXu0JduDFMAmibOQJ0UJs01vITXTegQyg8o2LJ+0TOA
 L9q9Sd2ENAS8ZAvYt1s9+iVGnZdiS23+LG5FfQKVaVqsHtlONBmllxAh6ozq/Pqnaf
 HmrRS40k9IHFh73p6S5d+TxEENM680dK7Qp8Uil2A5p/8Vbgz1HvPfAVJ9CHcpeos7
 2Bs1p7MIwVzQ+Q5PSwoNKoz4ZPeof8WghfRppzGeE7G4Z6Et8mvj3CgtGxAzQTzn+X
 Hi3LEE4+CTDoJfbH60iTOB0kE0bakC75tHvNQcszUkLdbxZCINMZL7Vsa9OJ0N+Pbd
 UjIvSXNACHkRQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, m.niestroj@grinn-global.com
In-Reply-To: <20261108213654.3157113-1-yegorslists@googlemail.com>
References: <20261108213654.3157113-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:09:02 +0100
Message-ID: <179829414279.3279625.6065181336733202966@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNfdhFC/tOb85OCMpbJaRgdPsy/79+7hgwlOxsd0UA8NZBIZQLpzEU/Q/FMlKG58USszyOt8ghm3g1zXIy9j2MFEqg7T1PZ9P/cebV309JOn+q+m/iyv
 lHxzDCPAh7afjepiJAmJoTV/iL2JeQK/CtFa1bKhFtZ60DZXDzzdd761H7yV+FgDUkHclvkGQhJC1BIwNnp3R64afk3OQKJm34C0Z6ICb1kk1vlg5ivExMiZ
 RfyzMI7NrWM9zJiUZ1hZ35jVV5KHTqF0ledPii97Z0EpUwk1/AEYYnBZ3YZ+zStI0w9QA4O5iBL2Wq2fyo5Q6Q==
Subject: Re: [Buildroot] [PATCH] package/dt-utils: use the official release
 tarball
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

> +DT_UTILS_SITE = https://public.pengutronix.de/software/dt-utils

Both servers gave me dt-utils-2023.11.0.tar.xz. The snapshot starts with
SHA-256 5a1ace75 and the release with d224d941. I checked both files
against both hash lists. Each passed only its own list. The release
includes configure and build-aux, so this also affects users of a shared
download cache or mirror.

Could we switch sites on the next version bump and leave the existing
archive name alone? I also tried adding a local suffix, but the default
downloader then requested that name upstream and got a 404.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
