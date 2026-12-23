Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6E1606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pp6WhfeW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y0E94Ucu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5042540B2E;
	Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CEULIK5ej1wn; Wed, 23 Dec 2026 11:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AF7A40B22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024179;
	b=DdjvzKltLedrF/boTit84fVL9CaJQQv8v9JbCJ97LJjnsdSwvfx5+ll35wCo4Vct6eK1
	 X3MMtceiMSb4fomew2RrRj0N+XuI/bZDLvgwsZa2+PkYlihu8tem6qChDTDF+PsWN4sRS
	 fMpmv5xgOBRundJ/h9ChSRbeQTLNBtlscojw2011i4zSTEsIN7QqEJL20PaaO1wcqTsR4
	 YqD6nEpWhefPy1tOIR47cS1YvyVefT8u6NuCkEKBF1jBG5Zyh1AHdobuiHEuFjDVupFRW
	 o/t0l4EuyLptRObwZXWfYTNQNHOHhSc+oFo2NaJ0nQXi8OQsFpQGsxLURDuI62Z5RLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Oi6Z9Sc4O8kuFWWdnvqPgUIvIIJKz6RV4e1Zv3lvBdM=;
	b=ryt0eyno3WjkowsBP6YRVAkFvC+adt5sjPf2nN5qZ7KbSS6cnINILIfHZUIPIRcvCwCI
	 mHkoJo05w3vts6N5+VYdSWqZHE1GQrHt34IgdDLTKFHV4JyXoUaLDjWc3Bsl5KO/5CxS4
	 tUsCc1CxpvbCoOkF37UiA6b8zhv15M+J5AiTvSEJVXDkpLK0TQ5NTQqaqcyKBrH+L8eby
	 stRTD2Ab9S208zvxpTQA7vxVT4AzveK2OHoaXiqw3KSLZT4feT8ZfNCkLdp9C6XAIQUCI
	 7zHJy2XRNfRO4Y2RIdcyPT0XoW7Vm/FVAYXphNW+Ek5JO/YWpWB3e+pCAF9UBs1UhAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024179;
	bh=Oi6Z9Sc4O8kuFWWdnvqPgUIvIIJKz6RV4e1Zv3lvBdM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pp6WhfeWBppeHK5jZCs22emFRlgTNkQm7f0rsH4DnD2/rJp7yMsLVhDL+mCDaAZnc
	 dUW9GrZ+gGKj5Xq1g0T1ZHiZRogFXqnhWwYiov0okhZXxtlRyGVNTHWkM6iEPmtlAG
	 xU1rmSlDn8JhoYCaRP+7ouBn3Di0fDhQz8HEaTg2DZoI891BAabLffhrZW4DvtdF1M
	 dpjl7FneqBgws7yFdrLfz2zhgNIm9iHHnk7cQH0UZcphZVR2gr2m94XkdpZHttTKEp
	 d4TNLWsb3idqMb/L26B/geCh8Z6xja0vu2nl2qFaGYWOGiqnSvpKLgy/NyAL9kdi9U
	 04vbv4eAORBww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6AF7A40B22;
	Wed, 23 Dec 2026 11:09:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DEFA2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E6EA3402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qFwjcHzmVIO5 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A342401B9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y0E94Ucu
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A342401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:36 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKDtxTUG0V5J9gKDtxEZ20; Wed, 23 Dec 2026 12:09:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024173; bh=6IEQe/B76Dx/D3NC+LFNNf/1YbOJX40nIbgOFCMw3q8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Y0E94UcuQAKtLP3hM5rFEm+SQmgXgxurSkZX4r6rPXIbnNA5V2XDXzeEw8jQpbI0X
 1AK+5V1dcnW9N0y3wzIFLZp6NabShNPyxx2VoPH8UeP7VkDn4U+do9eKS4/prdKzQ7
 thT6hnPeSqedlzVe/nAKz8gPMmEafgvMAiOHXgMyehPWLRfmrukbiR6KrN3y5DHRu/
 d17eeQTktOoJ9ghh/qPmOpygI3Dtxp2CEJUNlcQT1GXNYDZvFxglGe6iZQmUseDnFb
 m69kuMUeEu632OpRGRPBSpyBQMkWTJxeQw3b1RlLbsM6yr7U7VY4YaxqI54O/0yuRl
 ThXQCCpPuM/mA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bram Vlerick <bram.vlerick@openpixelsystems.org>
Cc: buildroot@buildroot.org,
	Francois Perrad <francois.perrad@gadz.org>
Date: Wed, 23 Dec 2026 12:09:33 +0100
Message-ID: <20261223110933.1742604-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260616-fix-lynis-busybox-stat-v1-1-a4c194132a58@openpixelsystems.org>
References: <20260616-fix-lynis-busybox-stat-v1-1-a4c194132a58@openpixelsystems.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHumkRofA28rh+Or7dUxQy0ZaLqrnv9yoZNX8gViHHTb8TbI5ey++SXWozAlVrtaVRdZcfr79zT8BPiffKvWDQm0yPQb7bKhDlG6iQWbXsIi1d2mlJsh
 CBS+d2434yrtEw3jm9JHe3UJqgG1EnTeKBFlwAxCM4k0GOXf7y/Rg/WcmI2aRtvurrKdiE6bdTA7sGgC32cAz0InpVR44iMVWgeVLGigc/npLRckv3gb/+v4
 ki/UzWsEYJ6NuqS4dp2Soy97Pqv2Ma0y8DGpGmHWU7FDajrDa/6gMQVvND7H0dgQmNn3TnxG+ZjO69JrKS+59Q==
Subject: Re: [Buildroot] [PATCH] package/lynis: add busybox
 CONFIG_FEATURE_STAT_FORMAT enable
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bram,

> +	$(call KCONFIG_ENABLE_OPT,CONFIG_FEATURE_STAT_FORMAT)

This is the right place for the fix. The same hook already enables
CONFIG_STAT and is skipped when coreutils provides stat. With Lynis
enabled on armv7 I verified that both options were set after
busybox-configure.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
