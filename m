Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813FA606A334
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=efzHHSMp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y5IroTcS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61A9880CB6;
	Tue, 22 Dec 2026 17:46:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLBkGcmcGwxh; Tue, 22 Dec 2026 17:46:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9C0F880CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961598;
	b=UacV6jbATtllTdfKY80phFyu5CWm3PXiMO5FxIWPrwrF6frAUfadZUjd9l9GI2vTBY9a
	 JHvhZlu0BC1LF1u2Tmi9o/XuTjJ81MsxaUVwn3eW4OBgurhYptWAF9CpiI7JcUDRS+K+Q
	 UtLEXfIh6dsbWFFzaO1HbXKkMokVT8tWASq3XQtrVFf+0kdjdhLy1TcenT7B0419qvxOQ
	 RFcQv6GLS/FtdShAOfwLVknXB/0lB4wwb5Rt46ZxvG3eVkWQvsU98XF8e9dpJ0/rvFz2f
	 +GHRG1vWlQzXEKvhaNr88mT2tA9yT1fUhRUqlRCi92dXsujyBclGCbqN4/JEoUFce4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ILeGzzR3QwZuitZOfZIVW2nnxgD4cAVaGzl5ad5RFdg=;
	b=m5BhyiFNbDUeRyfP8FdenDFSN2NX3b++/l6k1LnqVAv0ypkA3AwBvEc1g5HQUF+3pU0b
	 +TMfX+w0/fDVuuZSNJptZOt48mRuP8rKwK7VCZsZLtMyjzi9gkiF7kwJKrXanuBHvK7OU
	 pyYaN/1jgERHcBiupdArn+YTKT3DiD1L+9E3Yyi3rE1zrS4IZZ9xKSfx2ZjKbIZrdvmRQ
	 NKpxbdiasPt7Akm0Wgp2y/VnEcKXWP21UiCZsaoYjDWmqueSuuYQHVsQZ+nLs69jt/f2j
	 6bGIHWKeQbgiuVO2Byp5h0/Jwq+6dIjA/xefKbMU3sDM4cffwVWOQNvJa+Q62J3ynjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961598;
	bh=ILeGzzR3QwZuitZOfZIVW2nnxgD4cAVaGzl5ad5RFdg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=efzHHSMp1stpZIV8NXwsfigMYBnvOE3FhtPEou/B/iWGMsie0VzpgNLmDWajW05j7
	 Y+Zop7z0v1v6P2aTBAKBGO88TO4joa8E3q8Hs/s6lVjfforMC75Z+oK8hR6Frp67uG
	 FAR/TH89cx3w6DRLU6WYvsRA/EakAoNFIj0foCL3ORgNjtEpNAhNumrsQkDQog4wSL
	 iTk6wa5XZ//8spnQkG4jkYViqLfP6xX1rLepTy6yQGItx7O9wcdA4Ng6MANiD68vkT
	 XJnlJULldz1VxQfwB8QJTXyKHY1UCA37UO1EnhiqfKihSX1HTNToXZ7gg8P3+1juN5
	 MSE7lRiuIWXmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C0F880CED;
	Tue, 22 Dec 2026 17:46:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27D69105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D9DF40149
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eqDPjYJ69_8T for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 20841400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y5IroTcS
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 20841400C8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wUxQJ08W4Wdg3wUxeFpG; Tue, 22 Dec 2026 18:46:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961590; bh=9XbNgpibWheAjq4Kh9+FHyxYntsVob24ZGXA0VKDx/g=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Y5IroTcSua4cvH1HY9t5naVi9bGdUzKBKwUCGBHzT1ufGCERrdG5C481i5BWTS7tn
 6J+Kk26embJNr4A9K4s24cIPN8PJJxleNJjuyJuIZnYQOZPNCJh4PQh93UhIiuZd+i
 DSMnHYsiBB9hT5/3w8UnEKzKhfWdAKNRgHgi9ZQgQVtmG142or0ec5qchXROFD1mNA
 scJv5ka2+gvhz1dy2//xZCA+l4Qv8QizcQc4b3MZesF4wXykUdvSBHe+OVrLKs5+fE
 DI7j5LifVqknTFJLS2DxlK2g9V7yjC379WYRQXu7/J3stNJinE7OmYOWN1vGKKdPcw
 Ota6bxRi2lPoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:30 +0100
Message-ID: <179796149717.934420.9694929167448996133@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105132258.1868556-5-yegorslists@googlemail.com>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
 <20261105132258.1868556-5-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGAJXP/qfiZ7/rGtAyuQApl2Ez3fE7a4FHY/Rf6UCM+LKMYS4SHZB7wL8EBTuZMf3PLYt72APjlSuphc2Q8rjmbN8NDwclX5d/9kNQCF4Q66270t2Mz1
 V/Ex0VZjDkg5T3x9V01A61ziYWwrHYgmRjRSQ+Y3A1FizWPh0BOLdgtLSrhpmCc554AC59tfo4a3MuI+lqVmh08dmSJtYesgA/jORyrxltx5MWLyFQtVWz0+
 iAZaQuBdI3ul92E5gS4XFK+YuQCxiSTyxPiUZ7taS6l3WHuXVIrOohqEdJ/mNoFCMVAyVrcOnV1tqNUBZQedfg==
Subject: Re: [Buildroot] [PATCH 4/5] package/dvblast: download from
 download.videolan.org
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

Hi Yegor,

> +DVBLAST_SITE = https://download.videolan.org/pub/videolan/dvblast/$(DVBLAST_VERSION)

I downloaded dvblast-3.5.tar.bz2 directly from the proposed
download.videolan.org URL. Both MD5 and SHA-256 match dvblast.hash. The
new site avoids the mirror selection step while keeping the same
archive.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
