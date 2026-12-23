Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BB7606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NpwDZg/H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ipTdIJst
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98A3B60AB0;
	Wed, 23 Dec 2026 08:54:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YmjwIEEvnPXC; Wed, 23 Dec 2026 08:54:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A365760A99
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016088;
	b=CUvlaRpsr45kbpxGhT2edjvDnvaQXWwPzxk3JW2RjHJSwtPOfPdjEtt47U3ptBUl2tAR
	 WbLR417hAypHD1cPDIA1VBkaJEbd1A4qtr5/Zq1w36Db1tgqBdA1PHX3S352V1OLDA54e
	 EPaiNC7IjKpAKF2ZqvaaAH3UqbXE8I0/a+uF8sxAzTs5UEs6ixUPYArI8JiAjROrNKuXV
	 vfLGUQyeyAyNE60ckHn5x/WgCJEANIDAjcZ5w2asEUthwDXN2x2LRzJ04nkoGzx/pbDfh
	 CTDQiB7C8jYA9Ootc7PgGpyvs6R6heSAYWeaIIjHXTFMrct+c/9EeWkleNQFuYvqitA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=a0f+Yw0KOn6g5Cz25q3aXF7yn5tMi7foV57NyU6po6U=;
	b=NwGN76xLJGbc2ilDU9lXRr5KNrHELtZTToqpIwU7mdv5bQQDbhE9RBxh1vp0+PCYaTxG
	 9FCu9Mx9mNbGRpkXxLTGkg8mqNQazYKsbDef/fH3sHwldZYux+fe3pRvLGgapjLKpjOjf
	 rOa79OOdtXn47G/yOGTM63w4v6Nj2W+S0CvyedowVwe1CxcEyHpHmMMeUiJ0Ib70Vs+te
	 IwuJx3CccHhbWxnTrZ3N+ngy/z4dVrLppkgRce9Fxg780aQ9yXxpAFZqtNXzGFvstBZAh
	 sGWuIyfipbcw2ejxUvGX4gBtNMuKYiPFN1RNBBAvB0ZgwRoDkoLX0ytuJDUs7k87tcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ipTdIJst;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016088;
	bh=a0f+Yw0KOn6g5Cz25q3aXF7yn5tMi7foV57NyU6po6U=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NpwDZg/HlZW3jtAje27ASImSveH8I7baKg6ZwxQ5hJ4/6j5InN2nlr1Cx1Z+YUGRW
	 ostgLNm0A5IcpymuM+Iu7pr+NtdmafcJoHu6LSy6krLgq3LtCVMkm7XoxAll8bPebL
	 gM9tNzFFsN0rUr/Zz81J8ZeJZ2hVCqp6dAEoiOmBX5wMccMsnRgf9Ckxz7NoR5iEh6
	 nE96lJi+/MF0H/sUPpYxebCf4Kkbrvdwz6krdNLtQJJNEqjb0J4t4saalFG3it4jPU
	 tj14wW4b/iyDgCyto0xLzHlpZoON2RmYe0Vg4HvHaJ7mRs17usrHWueKFISMlDw9GA
	 8dtDa34fjZkRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A365760A99;
	Wed, 23 Dec 2026 08:54:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B615922B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B83860A99
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dY-7I4tpU9UF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD9BD608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ipTdIJst
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BD9BD608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7OxQwQfV5J9gI7PxCi2u; Wed, 23 Dec 2026 09:54:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016083; bh=RrQhyhBuXX6cByzfVWk+x1hVIsBWGUg1myWkwiWRg68=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ipTdIJstm5gvZ4Gelq9W6uOgNbvjU5Mcrwith0W9chmPlCjNFN8z/kQ7SXxMoOYH2
 I3kt7/oGS85eTFNXcdnu3IBlRLzTK0Tc75ARtv2FyxmO8fv2q92uPSO7177C8GHqNf
 INjT95FUFlUYRLOk8YOO/K0tXS1+4IfPUBWPBN/NKwgqU83YnjZbcDsqMefX9BmQZK
 Dioj7J0tMvjJa8AQNAc+N7dmLoVnX+JSq6ecX4iTm5HyrVipTx36mbbcMjVV/At5jM
 B26EbgiBlhu2H//kPXtwvNW51Jq9iGpF6WPKCY0AoPZa4CSK5Gbeify1/5Uktw4k8g
 Gt41TeIAq1ewg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:42 +0100
Message-ID: <179801602178.3730859.14742227107226912162@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260519112243.1793562-2-chakrabortyshubham66@gmail.com>
References: <20260403082641.491778-1-chakrabortyshubham66@gmail.com>
 <20260519112243.1793562-1-chakrabortyshubham66@gmail.com>
 <20260519112243.1793562-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDE7fYeX7JBdZgs9bEZEkxITHxByyGq8/PEshgdvUd+qnW+HVdaBhDmAyA7YNMCvOIr41IKRD63y3TiBa+5aqj2TSk+Ya++DwfK+IkHgCk6Fk/psbaH7
 0MiHXIVwCGcSy9lP94pu8Xq4JjQFxGYkWSUITFASEk0juoZ5ZCy4CoTNOlPEHutMHjFQx8KliqLXvb13mfdizbW+iaWEw3kkQoJOb5E0gVjWD98CeEqyl1xd
 fVhtVWm/OkDZIRVBTdyKAZf45ludHQT5k0DlgeeO700=
Subject: Re: [Buildroot] [PATCH v2 1/1] package/perl: fix build with musl
 and static linking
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

Hi Shubham,

> +PERL_CFLAGS += -D_GNU_SOURCE

Master already carries d950fff290 and 8dea6e7c08. I compared config.sh
for Perl 5.44.0 on static x86-64 musl. The baseline ccflags contains
-D_GNU_SOURCE once and with this patch it appears twice. Please drop the
musl flag change.

> +Upstream: N/A (Buildroot-specific fix for static linking)

The symbol renames change ext/re/re_top.h in Perl itself. Is the
conflict specific to the way Buildroot links Perl? Please explain that
here or submit the static linking fix upstream and link to it in a
standalone patch.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
