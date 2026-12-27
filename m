Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA83606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LdpQlcGI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2TaLUq+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B057605CE;
	Sun, 27 Dec 2026 16:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vFCwH-V9p_HL; Sun, 27 Dec 2026 16:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5F143605D8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798389244;
	b=bq/7JiWqkgiVIAJsPOBy5IDovmHDp+GnjwLppdNhysTGeuCtSw9pKex+f2dLzT2bQg3Y
	 nEBwNDnaegvFQIl0B1vjGbawpcQjgmOEUzsytXf/LKbnxDUpQqXqVVNV2PW2jkh0Zv+2K
	 ycOqeKmIzxTAhF9+9p2XgeD3WCTLx1YJ2fz+4juXYjhFm9PKXKnQiE8bEDIsjDQti6/+0
	 +duQt2Ros0w0WD2tKavSOOFwTR3LvE4gt487Mpi1FX2DRCg4G4xe0bU1JmoGB1vMoi3Mw
	 p0CQAYTiRsg4bN5mlWxII35TGWbmxN16j1uC7vsphgUvERkFB4rOKbWBxsZTDp+Uo0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798389244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vqtVBk/0ykuVfHw+g2K4e9v4It0Z6PjBA2ULkTfaaCg=;
	b=QtdIHlP5xhrqcqPmh5jq8fsU8QsqMdXli0iFZHdu4WF+tLlIoAzF50i/ncbM113Yw5Az
	 wCSEPtkMpBnVKKLLWnzuNYgAETubG+SDk3rKbc/NPMakWlWbm31buglqWp2Ucb8w/Sq8c
	 5qC3m0ptPa7w+PI3O3YVQoijK15RJEddXzWB04bpUzWW5EYnsM3yLR6xOf/8MS9CDNNtI
	 6j7up662bsJzSiTIkjdkLwglxfttnBXDHhvkZO7nefNhAE0rrOZwW9qV8SX74kw7kl4Qs
	 AIgWWB98Szn5n7bsRzvMTIZtjGH3ejEAvB5jUXmmyfT380rC6UnTxU5EWdoUKyEV26A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798389244;
	bh=vqtVBk/0ykuVfHw+g2K4e9v4It0Z6PjBA2ULkTfaaCg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=LdpQlcGIYPM24drOdRdS4XFB8tSEyaaqlRNzw5JXlIe+LdA8vWvFLEcf5bRmAMitz
	 dCabta495epJOescbB40S2g+76wp2RYwm1mLIuFqyqKd6+TIPWFNhMwznPVoVD8gOk
	 WLR96D490PSpcqgXCNAdF8TErxXG+VLD3dmRd8e1mjeeoPMtwQJU0UY64jDwT8Jvs0
	 rYXM7vDsQkTysKNIQThrx2OLT1GOUgLvLYCfCoLFvHWJQ0krDvkxjD09hL71cGk7uc
	 nb+oyHVsLnnRyOcke8LWlep7E0KX4wLHqFFgEGLyuyErYutZaGRQW9rytwFTJ1x9PH
	 SGba0EZa9twkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F143605D8;
	Sun, 27 Dec 2026 16:34:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E34E0D1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C910E40095
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zD9Mko7LIC-H for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AC6CD4007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m2TaLUq+
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC6CD4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:01 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso3458731f8f.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798389239; x=1798994039; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IMG/hdW7dZsND8IzVmAcewCI4whA3D9w/oa1fUTyOH8=;
 b=m2TaLUq+XZIfPjXcr/mvjqCU8tMjFGhsrwy1u2d/F4hrXoNzmfSnv+HoTSwF++pUpB
 GZh/GJEsMQ+hw92suOVPC27RdVPQi2T8P8saY6PP5zYzGpUvMlfp7ZuJH0l+FHNSrJc3
 cG6Kg1rAY0lzF99fkADKwR8xSxdb/bS6d1iOZvtLPLXXMp0y5Eo4fEXjU8SLSplllve4
 5JMnxHFJpd8+mskdIKeKFxDEkQ7eDa2vaT+iEBoGnaaaGFwIBLCcTQ8+2kYCJI3X7w83
 McHDxJyc3gM9I/2yhHGDkxkOnx0I3W53RUaDbKljd5N+ea8m1J8PmBbwqTNUDxskvR87
 WWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798389239; x=1798994039;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IMG/hdW7dZsND8IzVmAcewCI4whA3D9w/oa1fUTyOH8=;
 b=MXwNsb2TTbsn4FBXUDdxHUk2jWAW+Hoo9l/2J9XoIpaGfYhh0it8aYjRZovvLprGqD
 fM1JANC5CQ+cu0H4PWSWqqxgy9YgN4qMCwRSN1FEuiimglLQA+kg/ns/FXAawHxYw+lz
 1O00NkWvbayt9AWoTllD6rFL4ntrIY6MKJyysRYhr20zEKEYECya7gCouGd5yrrWvC4N
 mtDLxLqy1CIktGTQUQTfMVeq9x2Gh4X1z1Occj1dAl34BoTZeV6G7+4mRFg1zVRT1Dav
 oUUPNHkeVocJ74LSlj4r9tp+1mFA1rcX5R+ayKt8UHzkoTY43tie1uX2/scT3qGgEri3
 wb2g==
X-Gm-Message-State: AB4q+uENHOhF8Fz0YS/Nz5c1nDMwp3Ubv82fjhRsAD6qsYYXIRfC3azL
 cjLZSmXZ0qC4D2wNTx8YhYefRiqKeTQqI3hG5PAqX0Ka5R1B2Vp1L8um
X-Gm-Gg: AZFdTZeV4CklN3boWTNkqL1NcMfUBWF++doFr6U2aPu8VP8ieRdlffHG10yEidbKr7o
 SIfROBsS9omRHAnn2pi72NLpyHCfZ29elKDA//mRg5vN0kP1Ly+lt4ATUXea4FAb8uUD9BW5Q+t
 sznE79w7mxJMueZOH3RDn0M7bQM9wQJjOnlFQc3N0FWVKHJfVU7bpNJWulWZJNfhKzxCurduE3p
 XqQn+e0ixh55BjgZMiAKooJg8nRSmBoWPEJe9SA5obgPpw/fcFhW5J/IE9meO5roXav2YV38TsY
 3WqD8kbhP83woBJRKYw6ADgwRec/vrmo4GD1LlvKIRtSSjOYWsxv6Thah6gqpzM6gsmISlnVIcu
 JLcal7LJO7vjQYpSyM/yhGmNtvRuDEuu+O5KJqUv1r2yb71jikCY61rSme0tLMwk3Jn3T3ljBFn
 G6FHnzg8jOuglROBuGDod9lFMgA86hTvnCNFmImhW7mhuxvkaH1QurYYOrYvkrdezj1ZymAebHr
 CvU4qOYB0m/pMuPR3fYfpSzhm/nSKI2rxtodoY9lvvZLOIR7KvLMR5Yqoz7u8nw5G0rQfkU586k
 vh0UVAMbddRXG5AfDPNDAdCW/UuVr+TK7akmUOjqdeaVNcVxfXS3jT4Rn1nLB791+vimUBhS
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdcf8bd559mr298963155e9.6.1798389239253; 
 Sun, 27 Dec 2026 08:33:59 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm230549205e9.9.2026.12.27.08.33.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:33:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Fiona Klute <fiona.klute@gmx.de>
Date: Sun, 27 Dec 2026 17:33:57 +0100
Message-ID: <20261227163357.345245-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 0/7] Board pages and a Markdown manual
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/12/26, Fiona Klute wrote:
> We need to keep the option to build a single-page HTML manual (and
> should keep publishing it). I've seen many readthedocs-style manuals
> (hosted there, and not), and while they look nice, search is next to
> useless. If the manual isn't very short (and ours isn't) or you already
> know the page you're looking for the "best" option is usually to grep
> through the source, and that is a big step down from single-page HTML.

You are right, the single page should not go away.

What about this:
- "make manual-html" builds manual.html in one page, as today.
- "make manual-split-html" builds one page per chapter.
- Read the Docs publishes both, with a link to the single page at the
  top of the sidebar, and a zip of it in the download menu.

You can try it here:
https://buildroot-temp.readthedocs.io/en/latest/manual.html

The board pages would only be in the split manual: they double the size
of the single page and add noise when searching. Is that fine for you?
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
