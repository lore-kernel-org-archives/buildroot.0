Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90010606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IEZSgJGx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=d5I0yyoO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65EE880C6E;
	Sat, 26 Dec 2026 15:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nxsjI2EHekWK; Sat, 26 Dec 2026 15:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 959FE80C80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299824;
	b=kiv2DoLv7AQrnyY3ztHbezHxUlw1MRkYW2hDe18IGIOOgrHznNQepSFY/OkQ/oS36j7T
	 zkubCl88WIVhM0yvJwZiqOfVkVBitVo61rPdRC++yq1TwJwmisdgLGRKUZfXEcHb+mAxt
	 Ap4XtGiwdukSEAwF27KkLl0t9JMTpM3W53OJTpZbcTAmjkx0e3oAqm+bsrzRDcmG9E1Yy
	 X6Mv1uI3fzVUZkm5NIXfbsLbaV/St9I/arbkKjII/jzPnzJ25eXRPTwSTjkYXKlOyW/Wn
	 Mk9byMWAWJfq42PA5Dcwm8mifWuhe8d0YzCnRJ5BRfQxmuGzbtkPhOnm6z6fJAlo5PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5kwD+BhaNK4YnwJ0jZVueXVNHHrRYzgS5MMBu1Mr/vI=;
	b=NZOFTFtcbVkmaeYTSn0VhGZWpC8mH09NrVT1h46tTXvWFnX2BEbIUbI3TcZ4MbqH0XLe
	 KBZ6bfVQHJrfOQU7MNRedaIOf1gO/U3DvuLue8lN0FUs79MLx4ofbO6cj8Z5w0rv+xBs1
	 RFxjFwqObHX/Cg3EE4qnY6o2krv7lyCpZjQjXKYRcCLMSAo8zDwK0FAHlfO6DcLBT5evy
	 WYI6yoZ0/H+8RklF6HajQGLWPT0lXq4bfBacXC5Y9011rPaM0fxqXK7/ZtxQRFdJBeTwz
	 T70Oak6r9g+5jbBFk8CmeSsM5PoZ0UPPKJum9eO+6f2EnjnI0aHjIEZBXcGXeFgmWdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299824;
	bh=5kwD+BhaNK4YnwJ0jZVueXVNHHrRYzgS5MMBu1Mr/vI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IEZSgJGx6fGKgPPOcUG6JJDU0Pn+LLgnbcT/i/nYzh0eATx63vjnOEbc/A2oV0XFY
	 KeG/qFHgPX8z9so6Bt67sNdFKivxxAnaE13yoveE0Wt3iHtBgZLRkJhENnGKBhEzvm
	 x3RPINDfnHkTYOsPHIAwUFHVy7DjAsMWvsnZWXQumk5/TyktZ4pYf5itFdYNebX5ag
	 +kbJQTysofhLJOjb7oUiLh2ERNua8ZK5wH2Y/cV+KVfthO3bxkuaYmc/WWYV3ftgKn
	 ufSka5ls4mtXTCBHIIehWRRgoPs/w2POytKRl9Xiqm5yT4s11ag65nEcmDMdYoRV83
	 0HMyFFWGOY4bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 959FE80C80;
	Sat, 26 Dec 2026 15:43:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 597D449D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4B8D740528
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iCBqG3nIn3pc for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9B9CA404F5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=d5I0yyoO
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B9CA404F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTvfxG93PbYILhTvixhHvm; Sat, 26 Dec 2026 16:43:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299814; bh=uCDler1RoXUkJYhLQJYWX78pgNA2vaDl3/E639azHfk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=d5I0yyoOXaXgIgWkZXp3aWJmuDiljC4SfcKOSF15qR52Tc+myg4x+jJHS+LsXYNF2
 +LdnDXeYwfRhafl4Cfawe0oqdm9XmS5qzDXWSfDJJCXxI3ftMC2tB6zHnVuPqhbxtI
 ze0jcjDNS1VVHzvNQmkLkcVxXStZrbRGwcBiXo2Tsm9WVOpnhJnDxVKjci6aAy5dBM
 kEGfk82GwjG/t4VquU+wcrhqr32DbSwoZprf487xGdZ31p6BH9CTdlvaI6vlah2+bz
 1AfDAu297oDxyoF2YJLg+13MGwiQG848FueSKdEf2uX7731xb2t+7c/uygmzpFjnki
 hqkHIr/j1ZJLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com,
 flaniel@linux.microsoft.com
In-Reply-To: <20261102085425.2117520-3-angelo.compagnucci@gmail.com>
References: <20261030152434.3738285-1-angelo.compagnucci@gmail.com>
 <20261102085425.2117520-1-angelo.compagnucci@gmail.com>
 <20261102085425.2117520-3-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:43:34 +0100
Message-ID: <179829981430.3125045.10604550032266603772@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOo2BNpMd+taULTRFxZOVwllyLYl3kDz/8JlpizEdbcdl3JSkvfedH4qGlc00pkgvfqvBtr6+OL0r3sDDVyoWVv4O4cLifyJvph2W554QmAjojTnVzzN
 MPx0FpmDtbPOFeMMnYiY+wlq4JIc7foKmvUL9Dkp1xwVVU1JC8T1hOFCkA13BTfwPt2MrOi1HYm1ZF5NUIhusX8t1RPzOaV1iqzXwOJLfmSapD5GK+7BPDTP
 1L4byMg4K9pjFm3+INUewc8w14FbrHsbkqjCP3EPnOmsrfACgqOtpDj5tiqB/zi5VetsnFwOfmxpgJWEdgvAtGEzi431L+MA8z1P9vX8Ld/XQonps6PcZ1bm
 Bco3SRvH+gffyTUl981daE410w6u/Q==
Subject: Re: [Buildroot] [PATCH v2 2/2] package/sysdig: bump to version
 0.41.4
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

Hi Angelo,

> +	depends on BR2_PACKAGE_LUAJIT || (BR2_PACKAGE_LUA && !BR2_PACKAGE_LUA_5_1)

I tried the two Lua selections on x86-64. With Lua 5.1 sysdig drops out.
With 5.4 it stays selected and pulls in falcosecurity-libs. Did you also
run a chisel with LuaJIT? That's the other branch of this condition.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
