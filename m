Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF434606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oVU/rTd5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ipj5C+Ct
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA5AC80D16;
	Sat, 26 Dec 2026 15:44:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5OzLMBEAkxDC; Sat, 26 Dec 2026 15:44:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D2B0F80CE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299868;
	b=n6woZ0JIb1ozjcsN4qwq8w+Sob9t5Ji6MBzfvXuaHnd73ofuuG57SyJd15LBvUTs5tue
	 YsMeRozY3EhejtAPURoG3B0GUh3aJ6dqdTwoOAjpPugMHsaKjp0txvvy90U+KIuJKbKL9
	 s84nmkrRBRUJ9MmvS9azG1MdhQolTV9FcMHh+F3nCSOIriRD3zj0QhSZawk10ii+hkFNt
	 wsYHhe40jrYu8E+dNJwPxzCBbxwulspR8b6SdgQNs4KqOhr/K5FfFqChvu51tQCWESfiK
	 AG0kDI9F+LKTrK3CuRG193QO9iq2XiEA8g7htMSVNDPLPK1XOVxz0rrKUyaA19536Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Qmch5R9v5ijIuv34g8QaAuiHaAKVu7BvMERFUSDbgyQ=;
	b=FfFbN4v/P6OhQCU1R92YOCaE6ou5mH/ZZztTyyU1Wk3ZVF8JBtA6X0iAE/Q9JN3deBJ+
	 4DoXEvROmsNEMEDI+Iv4uU86vP5GEkSg81QDuHd0uZiVuYgGAdtHi0FTzvdM7flCYYJWU
	 sfjWO4ONvNLknZhE6C2Ry1gt+dIxSfzNkh/63WyjqrNWCoEQdvdHdD4I/hep2HUVReoqw
	 m6BCqMB+E2qOqmQHU1c8B4jlGOlt19BijzSRRjvronohM9jPjJhowca4Xv1euPLp/ILGc
	 gt6P/93UWRUWt02Fm1vQvmQ++TFyVprvYa78JFbM2pdabNMoh21cFteVokapKyv94Fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ipj5C+Ct;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299867;
	bh=Qmch5R9v5ijIuv34g8QaAuiHaAKVu7BvMERFUSDbgyQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oVU/rTd56TInzMtVDqM6bELvn3Oe+bG5vFocTfEOKk2Jt5aeZ9Pr+YtlnKbkCMs8t
	 XV/C4hteKkbE1TSdIIiifle+rnuLJ/RdAwDmh6jhk6J1OMZPxi6AmxuzG0E4YVsO9T
	 +ZejuubyzeazKNBki29fQbAZ12b7KJ3oMPWx2nwBcZN4wipCcx+ximvIJO4xqKcxyG
	 mt85haHcILpCQyOU/fe4zIE0yG4tM7YrEi/vcR9B082waMwo4m4o1GIhpWGrEb8IIn
	 SzJYOe6PZK8tdopL+s6EwqHAJVImBknG9lc3UU0BMp5AjneXAVo3AV0ENKPFtMC8fV
	 sfsnA/oghuPYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2B0F80CE0;
	Sat, 26 Dec 2026 15:44:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A837D75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8DB8280C7E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1JYrKP2-GeHB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B250880A58
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ipj5C+Ct
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B250880A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwRx8CT6ct6mhTwUxIZhv; Sat, 26 Dec 2026 16:44:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299862; bh=pg+RBITfoDpfXIpV+zRfkZE466Pj+iyJgVI+8Nd6soE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ipj5C+CtuVdTxdxCjrT6Ke8gAtKZRlzY1koF6tMl6m4YjBfrFrVsv+1rI/Jfq4w1A
 oitYFKlQ9pm2lSPuSvrUHyTN406S4AKXNHo9NuUjLshc6zP2TLWUEHeoErXlFhz0ii
 roGq+1L9+lEq0BpFCy6FcYJyZ1gYE7SA49c3iB62s5eAy+qqXpR6Dt4ohjYQIaDnX3
 +z4qSfvZ6NyiNT72kBrWnepTUIirjxAd05ut6HC2PF/UU5dSPPZ1AYX91Us1EHZU+b
 OqEqSBM67T5npD1EMu+tKKS0Dm400u6NPqGy2mitKdoa2xjwfvvggreibL0C+jRkTU
 imVshu/IvPN/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, alvaro.gamez@hazent.com
In-Reply-To: <20261112080244.2936949-1-yegorslists@googlemail.com>
References: <20261112080244.2936949-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:22 +0100
Message-ID: <179829986228.3125045.16631032780763694155@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCJczz/2aCeJ5QjysnnaOC30tmCpDRPmXKEGv0yBYIy2UucTpT2sk6F6uUC7GDoIzxTEYpKnHcHkOX+KDNiZOW9rsEof9TOcTD0yG99/9Xg0vyoM334n
 xdEHi6tf8LtPv9LjGHbHBCRcjfH7ZImlZ+NjFYH4+aBQisBzmEO0A10NKih6ntqlsJZ/SREiGTOuCBKP3ZJKZAhFBcwdWtlOtpBzkx1XRvw0qihTocEd4msK
 UhLQvgu1Sapld2Nrc6H3vYIEMINBt9NgJAi3LRdi3rAMeU7UJqlveJtk/6yul/uEK3tBiohzHHCB5auo+dwKEw==
Subject: Re: [Buildroot] [PATCH] package/libxmlrpc: bump to version 3354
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

> +LIBXMLRPC_VERSION = r3354

The comment immediately above this still says 1.67.00 and r3335. I'd
update the two lines together.

  # 1.68.01 (code/advanced@r3354)
  LIBXMLRPC_VERSION = r3354

After retrying the SVN export I built both revisions. xmlrpc_version()
reported 1.67.1 and 1.68.1 respectively.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
