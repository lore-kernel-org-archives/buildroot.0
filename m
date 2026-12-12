Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95302606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rMi4NQG1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=knkNOwkH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBC9640CC7;
	Sat, 12 Dec 2026 18:49:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MHvk8ypX6Fhm; Sat, 12 Dec 2026 18:49:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D091240CB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101356;
	b=q3pN4KHuFpFA0SR+vTiNn6GRj/TVJhR+OGiwqsSv6C3ZQaOdkLtWxqwraZXb2vIo5whn
	 zBLsVfKBKyFAdROVQ759a0RbNVW/4/byAq67+ovtJ83pso/KFNc2rDhg7QQKhs4imGqb8
	 UPHmtnqBoU7RsUl1Bq76nCNEnUlMn84rh6qKeAOHfIP3EropJArvc99bTF7ybq6HvYEYc
	 0Jyi+Jqpwp8XFW6MbP7pcWXwuoZyihwZhJu4MQeUYJ5qD+GxI1asA8GBUD7hJ1hLCnAgR
	 KXwJp+OgU2CSxSnzhzzfpzNmPqXRp2PcyKXFPbIk0gWzi8OEFBtNlLltSBQlPylW+gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=g3A7fIVCErs9HvqFOlSqqJeeaCIhFEJg1TLajXbqzkk=;
	b=syUYwKm6T+t2fphuIDioLczN7U09u0mCejGswhW3LmpXJKgW+xi8JWebNypjt7qn3jjO
	 a6ti6XKb93V02Mh452P5ivN2t0yDAZzoYQhXHt+sN97I+DTwSoPmjoKV3S/JmrNqiz4EX
	 l3ovkM3JQEYkOS5sS1znTFrBM87H8UfvISSzQaa6kvdHQoWdAUJFFbgX56iCX4Sh9skFS
	 Dx2FwuAQusicSssRCikqXfl0+Vi7z5vH/QvkFcMUEQYc0SH/naT0wqHlibe3gW3QXW4iz
	 IdTPzwYMYr8ZnhSus0KcqMuFmju0Sudy9bP257IdwpmQ/BLbgl8CorSM68IT7G5d7YA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101355;
	bh=g3A7fIVCErs9HvqFOlSqqJeeaCIhFEJg1TLajXbqzkk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rMi4NQG1NErP5EnSYoq7OyWq1y9CTNIWTVzMg4kBah1WazYorQR9KYjUIbtuL89fJ
	 eEDiBVf6b9FG64v7KvwNj5L+2v62Rz8/IOe6fRt/6YiAxun1XOVSkq+RJXRLVDoN/1
	 YXg5RgfNa+2wmNcjZ9P4Wr6eK5QD5oObA7RxyMQRaeRpoT03uo0o0pAbYynk/gPRgw
	 XLu8BxxJxyvre0PexE2kAmPEnUtE2YQ2kzDavdCiYZqalFvkYYt4bMlcTVUdkL5O5M
	 q8HDD+TwacIU7VEtl7q+OJaFZ5qmWxPotnrD1X4ap4NRebBltBAS0wwHbYk2WOvP5T
	 vec/H5Sf+1B9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D091240CB1;
	Sat, 12 Dec 2026 18:49:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 60AF892E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 51ED44016D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2HRbjZIJbNY for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A3E584004D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=knkNOwkH
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A3E584004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cS9axeZroiOfWcS9axoV7w; Sat, 12 Dec 2026 19:49:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101346; bh=WB7fqZgdbzm6och6pO6+XjjG9ucb3E3TsexNYil5Jn0=;
 h=From:To:Subject:Date:MIME-Version;
 b=knkNOwkHFew3akXjUEYNn/5PwM1FgPRhN4EGYJRcqtphob+2f0XnZQJ+ivPZVoSpf
 wc3T4pP2CXfWHufjQBwx5T3qWpuw7xHD4cfOHvqqs+PL0S96mKTbeaom9ICVPeY4K4
 6dAaNcpggI4Rvwaw/S8FG3oXVcZLocT1PnNV6sSBFBiLYhxZqnVKHLJElzuIuQIQsW
 PGxI6mXWKk/0yWTSXMk2Cw59idsA4kYtdJnkZczFAx6V9ZL+j5KGAElrZFGr6fE+L+
 ex5ppSERt2hdS6p8t+DSeKCGMtINDYlhJIR2W2JNXCJxgTLaVrE7xd6yIxDE7GLKzE
 vwTrd2UZnu/xA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>,
	Thomas Perale <thomas.perale@mind.be>
Date: Sat, 12 Dec 2026 19:49:04 +0100
Message-ID: <07e85d45da7063f2dba33a665ddf02cf48f85483.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLsmieYuQFtKhwiLwhfOIq5KL0wsEP16rkMA9dNlK7INEyZkVklHuZ7fySXFQE5K10TRYqY6UvS6CF4fvETn4fYReDUI7fHBpHNdeGeC1nVSLnVb59Qz
 m42lKQIENeX4lChKHQ/hNUQpxXROeF4e9/wj6wf+4h5jovBUpbR1A5CUuZO1i3GEUHOfVrvlWxOsTM6S7KS2KLZkMWJ300A5OPIPh/DJZlpJoGTNIqRKZFff
 t3XF4fV+L1mtwkEUUQc+4LU4TLjA08dRQ13fft1ktQKiLyybw6GK3ev/KrqIGcbl
Subject: [Buildroot] [PATCH 02/12] package/bind: fix rndc key generation in
 the init script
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The -r option of rndc-confgen was removed in BIND 9.13, and it is now
fatal:

  rndc-confgen: The -r option has been deprecated.

So S81named never generates /etc/rndc.key, prints "Initializing bind
control key: FAIL" at each boot, and rndc can't control named. Drop
the option: rndc-confgen uses the random number generator of the
cryptographic library.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/bind/S81named | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/bind/S81named b/package/bind/S81named
index 1da3008ae2..6561e18585 100644
--- a/package/bind/S81named
+++ b/package/bind/S81named
@@ -11,7 +11,7 @@ case "$1" in
 		    printf "Initializing bind control key: "
                     # if rndc.key is a symlink, the target must exist
 		    touch /etc/rndc.key
-		    rndc-confgen -a -r /dev/urandom 2>/dev/null && echo "OK" || echo "FAIL"
+		    rndc-confgen -a 2>/dev/null && echo "OK" || echo "FAIL"
 		fi
 		printf "Starting domain name daemon: "
 		start-stop-daemon -S -x $DAEMON -- -c $CONFIG -u named
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
