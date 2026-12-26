Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2481A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dr/CsgIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=F+n1zrM8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E80E0406A7;
	Sat, 26 Dec 2026 15:46:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXlwEgUcyi6N; Sat, 26 Dec 2026 15:46:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 201AB40624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300010;
	b=Xz6Hn06LRZ5w2+YMfQZkDllOYek2KyzmwiCdF5ULFv645hZTDqIFyf8xPmh/S+q/JJKZ
	 rsItDOKM+AtI4jn/2+vBrWDXIym1LSxKEfv7fgtLnhq+/AqsJq3AX9I9ZGud8PNB3lcsg
	 4XPDlHfBBilEnOBBe5iyOpduHwtGsZr8bF+uKHZRsOCyQW+3KjIcoEBNNq+lKu+DLSR9X
	 lVIqvzZq9yknKBVyCG6xGN4KFczPECx2B4kzDYXnL+gdFioWoef5aVzLho5SO3Uwz+8QO
	 rtoNDgJSqFPesmf6R5Rr/TbsrO5DUtNe7cmT7vHfv1/wz4rfmzN0ddw2UXggUqjNa7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=51c5vXtHiK1lG38NjkvFV3iFMKeaMN1zuJ5DAeG/lZU=;
	b=bB2UKpDhDe6vowK/a1jzJ514NbF4GR/cGjv4Pr4PWFQmTgXXU5+f+U3/42dwymV4L3Jn
	 yvb+TnzGtHJ8+8k65iUrBlCC4olLpWkRVDQKJGCFGZxHS9O8yabZLZVxoRQQHiFqytUza
	 dhFnTm0vernETldjoSsGdt+wRG4Qczz6phky9u3rKMsnCIRM51vMSnDKukC1udgIolsOO
	 upjogjU9COmYd8/tUwhQIWXOJ56pQJVtxjb1pG2qX2M5kf7EkIqrJ85o8meiPL3/U50aq
	 +Zq7KTI3TinezqiMZODLbiK4pa+lSZH+8s+C4UnAVTZ3Gf+74K541GvS7IA+g9fzQYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300010;
	bh=51c5vXtHiK1lG38NjkvFV3iFMKeaMN1zuJ5DAeG/lZU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dr/CsgIEKkXG0RhkiWWYTyBmgQZ/K7kVvHJEGFPCOKVbwyv3pI4Zvtz50GMTl2ruj
	 RO7/uW5PSIfYRhpjndVNogBPzIjWNNDsUUnXgHXM5Ba6kYLtH+hL5/hFbYbN2pUtjc
	 dU0WN2tyRfdEf9KKrBHtmWKRPhXL4hDlogWKL5eGMf8/DZbR7SU7PQfSfNXBE+p52q
	 pEVzPwN2bn46VREFzkxYrX5PR83qZ0IT2vwn2d8ljyPK5rIypWUuP1hd3yi5HZk4qY
	 1CfRhcCp9QWXsOZCk3K2y5C2H28lTqJy8IO70h+YceshbO94dFNFLsssfdcUs6hS13
	 ep6NeZwgNxtbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 201AB40624;
	Sat, 26 Dec 2026 15:46:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2583522B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 234E180821
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MjAB5WM4ya0C for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 48AB480881
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=F+n1zrM8
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 48AB480881
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyix8DJlct6mhTylxIa5x; Sat, 26 Dec 2026 16:46:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300003; bh=HdHfEv8BqtaEyFixCGvrZ0ZWdNjBjbhfRRPOi01bwXc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=F+n1zrM8juNfrfWUfrCbFHkwpHtYGdErYad2gfvBAUJMgRU4bD8al/FYmZPwf5Xex
 1HZMDKXiZXJxQztQTo+xl4zJiLyNKsKwtgKRWBAchUGZAHVwI5l9Ci8BEFsQD/Q3HU
 SighdRIn/gPf7QfqsxrJqpdWL5a6c+Fc3zFWmMBb+p90P7VzalgLfBvYjeUNGEQVvK
 gRUw1ecL7ZkGmLyqXxWqKRW/Aa22IKnUL6ZEP7XzFER6CZoZm5YGf7klsBEFvqAjTm
 fPZ45aFstPbBJf/NTZItR6tb4NhLB2ECX2KnvdCrkruWR/DTsUqNqj1d+eM/PgC4us
 ka7Nk6lubv71Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:46:43 +0100
Message-ID: <179830000320.3125045.7636739054746770192@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNOj2UIWHqalsjJs5XD3h7EqA2z6xPsTlCSjm/LCobbZl3rzugTkTFBWLNXC2fax4AqJCrPNFUcFhJtcugFGduom/QzWrXaQ4P6rXmr93SUQFo210+4i
 wPkcFomdUObbZ9dOYSKl2guhD5sMsDfyd60XtwQ5ojyjDsgka3HWPXYfeAoRKF7KrjYkZ4aXrjKZLp586KXeT2YeBpEXeZrZctJrbRew4HPCpi82V/44E36p
 9a3Q0aNkfsdhVbZZfAqC5LgiUzhJeE4T7pVdxx+49NAlB/0SAk9kGTsu2WRjxurhVY6iuhUrtmrUgUWdEVXL+o3ZQKBrfLdMkIY/kQpVGtUItZA/+/ggbNq3
 9cECVtD538RAzPewNgqRKiXDWArfYhHrMpuMnWKvcGPl4BqR48eOr7KBwZ4aXweUM+BYF5rT
Subject: Re: [Buildroot] [PATCH v3 1/6] package/python-web2py: keep the
 admin password at boot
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

> +			-- --nogui -a '<recycle>' -i 0.0.0.0 -p 8000

I captured the arguments passed to start-stop-daemon. The old script
included literal double quotes around <recycle>. The final script passes
exactly the string gluon/main.py compares against. Keeping this fix
separate makes sense for the old web2py package too.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
