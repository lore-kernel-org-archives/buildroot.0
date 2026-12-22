Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8680A606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 13:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JFUuOYF1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4KKr/Zt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F7C4608A3;
	Tue, 22 Dec 2026 13:47:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rdOnDy6mdRM6; Tue, 22 Dec 2026 13:47:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B901608B7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947223;
	b=NG410VkrzlBwEpWy5o1dT8Oj8beuOWUZc97JCFyeQ2IvaNrxwB8HSbr/kXkbDUAQ+Z5E
	 G6feeZr4QcTVY8StuGZ4BBZUs7XpHOom2JwrRwsT2Nlt2HjuFaH98SegGlW4nmpkByd9+
	 W/KO3G7fwOePDwIR5YZ4x+5u0cHO8q0SEtDzsV5UalmQVEEIfBkI0j/L26DE/NOuRyAZR
	 K3prFIECciqTdJUJi6rUFh+SkFE4A9b3hm0VHh8KWJqb3gyVPb/txqEyRpobuvhd5hzmb
	 GT1H+CW+8Ioc1fxFnQQbnO/rkDc6M8ouzmsRZoIJ7jDk7EFNt/CHPwRp5g2ohHUJ5Mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7Q9I+FPaSsdbr4iYUxyLXNQFwc0qewpXeSAWhqE7Ae4=;
	b=B/u/VXT3M1vOiGT49GoNk+XUKCFuavTaq2XBhX4T1UsnitO9I8lMgzkkRyeiX7/37D9G
	 c8DM1ZJKx4PY/fWIn2+iAqIvu+1c8EvJU56VELahzzHTibM/O0zHQEIU8dhQe1hfmYbP1
	 X5g/1MvYDhBZERboDucPVhUpdZj7qd5IOkwNdFYOOppcVPgog3JjyvvQrpHlmXrsLNP7q
	 6ZJX93Wyl05T7yUWS/q7h/ppeE9QP6/th2yICxgjhAPQEG7PzK7IRU9iPnU1Cus55iT+n
	 T4IMaCeOwEuX8epUhHO/vVDFd8Irh8csu/BSM8LqvXJ1VEfxZRhlic0reynoRdP7RQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797947223;
	bh=7Q9I+FPaSsdbr4iYUxyLXNQFwc0qewpXeSAWhqE7Ae4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JFUuOYF178mCPrVbk44QsXlowQ94OidNh3h3ePOTbYKpBmgrefKeJJ0lxojEqQ5x3
	 PMeJwTcJ865xq8HdsFXySnllpAUyVAi7jkaK0E5lxW74cFKh5/fcoTRjYjtv4SqvsG
	 YwT6D1aWvoZv3bwb++yQeVRgGm+TpdYFHVRJsc+By3Nvx+1kjbnTj51huo9P78rJeP
	 2Q5V/2i86itbde8iejwPUjfY/PB+M4pOaPX3wpo9uQcWAT8ORmo27KK72NjxyHdNcw
	 Tp+kDjowtb0z3Bji7jWUMXPX8rLFfPk7NVC6kEjkbTSynbzYELkpUa6yuOXQzNJnkn
	 lWep0UkD1z51A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B901608B7;
	Tue, 22 Dec 2026 13:47:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F2FD83B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D90C48084B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DqsEhCuEo7Mx for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 13:47:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 414C38084D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=L4KKr/Zt
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 414C38084D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:00 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38abd922fc3so1325329eec.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 05:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947220; x=1798552020; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6igsOIzRzWvFeT/iS3Nga1Gz7psVjjqR2miXt3yhdgI=;
 b=L4KKr/ZtA46eUv3eO23w8dsw/nc2lDORWGIDTjMFiFvcEf0cDY0YAuptNquh2YEpW4
 hb4TWdh+59Rowe5Zs+nRPRm9iR0tEYbVKFBBP1BG6RaIiq7FHb4JVzQq+cE1zlViLhVz
 CxnsNet5cA95H6eTnjbuySPaRLCXtDbwC1NQpjVlDZa3/Xb83oGCqfKjJa4IuL70Sk4E
 NAMQp+EfgPpjafEJAdv8q0f2QQcTLr0ORZvXm3dEn0xZXOEiBXfOCJJEtPok4cVZYwGA
 xS6DLErk9VnOY6Zj3MohJmqK6rehfAWpiE85ILqFdhXiLJfm4pdngdw/rOnrG51QlrTx
 bThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947220; x=1798552020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6igsOIzRzWvFeT/iS3Nga1Gz7psVjjqR2miXt3yhdgI=;
 b=VulaSm0jZo+h6pqbRt8KEUUWBBb4upeqL706GI8FHYoL+FSJA/nHVUKXghLZkVV8ex
 9qwEqHn7FqEDErZqOi1TBosyAbX8eg1+FyK5a9EKNPsVK3UyZBh23kCLLoEn+KOeih6P
 +wkUqWLpCjEdmCrCFr6I3v+gP+VYt7NHKfFc2Cbv5zaOgaTOe8uq5sy9p94b2FtenMq9
 pgIdvZdZs26AgJA+UsKtT92vGzhpaZwgbHtDM3BNS84VZDHF2AD26ecgIvbIO4o1G6vl
 Qh3ZffNyZYd/X357lZQYNcPcPESVDFVufCNu8+1s5xFr2cX1AmMSdt+wka24yfTLa2A8
 Oy+A==
X-Gm-Message-State: AB4q+uHjY6fi6vus4MZxpA1Wx9PCwkId2Gtk0rbfq6MQuyWmDqHdlj/4
 P3H82z7efIs/SXL+KNx8cpBXM77+rtUU2R9LSk5FuKv6fDLJ4iUDAed/wEIPdzdJ9lY=
X-Gm-Gg: AZFdTZf1WNgx3AioUCZnICsRnuXArhkmWXm6OsZZYGovCKswq3IKr2KTxglaRWQr9UN
 Amtd+n1R48YqkeKg/Aef5UUfl6fAp7UnjTiURVswBlE38q1XRGlrqzjZxBPwfw/VHxJQrdjElm7
 Ui0KjGgao1+/U25Qd8mylN21BHs33TMLrOGPHHJSXIdqkkZomLiT0e2nVyX4k6YzHJf7FthOwVq
 NYbcNAa+7xr+OA7p3MjAonUg+n665obEop7Z9ZBp58WfBI5BuRANIXfd1WZPy3KQqD77GcEflYX
 8K66vx2urQLB1f8avTzEFfUtuVY6wAorWVq72FjoN9vCbN+4qPESlb+24zBxNCQ0Xdw/8hvk2yA
 5si8mx8aTinC89rrumhbKeQJo4kDKELBj+4PsepDQ2uQ3diSDrhPH8Lty/TrBvEox9Bj/21zBpR
 GIYP2b8XzmGlzl/wSSewbVys/bNHH5NLMafONBrkNp/NLMvqQmPQpeep3ju4SjUlQY92GRJxUiM
 mPJzKk/lBR4EoTfRI3126DC84bepfL7oggEIzs2MW3UxFiAmcyhOyMZw8bpOh7qLZfXojgYo0u4
 BB28Sh0rpVtFN4qxHVoecI70VFEjdisEzk9khKEgHjU9I6G93hEpagwQO3FpSC7IzrKiT3Znl3K
 mPOysh7U=
X-Received: by 2002:a05:693c:2341:20b0:386:ea31:7123 with SMTP id
 5a478bee46e88-38b278d9d1fmr1737346eec.25.1797947219739; 
 Tue, 22 Dec 2026 05:46:59 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:38:a44b:6f6f:ecd6:df8b:aa08])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300b51sm33761835eec.8.2026.12.22.05.46.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:46:59 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Tue, 22 Dec 2026 19:16:47 +0530
Message-ID: <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/2] package/ulogd: bump to version 2.0.9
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bumped ulogd to 2.0.9. Since ulogd 2.0.9 needs
libnetfilter_conntrack >= 1.1.0, I bumped libnetfilter_conntrack to
1.1.1 first.

Changes v1 -> v2:
  - Fixed the version and subject from 4.0.9 to
    "package/ulogd: bump to version 2.0.9".
  - Added changelog links, noted the .tar.bz2 -> .tar.xz switch,
    checked the minimum versions in configure.ac, and added
    utils/test-pkg results.
  - Split this into a 2-patch series with libnetfilter_conntrack 1.1.1
    first and tested its reverse dependencies (conntrack-tools,
    dnsmasq w/ conntrack, iptables, netsniff-ng, shadowsocks-libev w/
    connmarktos, squid).

Shubham Chakraborty (2):
  package/libnetfilter_conntrack: bump to version 1.1.1
  package/ulogd: bump to version 2.0.9

 ...-fix-build-with-kernel-5-15-and-musl.patch | 60 -------------------
 .../libnetfilter_conntrack.hash               |  4 +-
 .../libnetfilter_conntrack.mk                 |  4 +-
 package/ulogd/ulogd.hash                      |  4 +-
 package/ulogd/ulogd.mk                        |  4 +-
 5 files changed, 8 insertions(+), 68 deletions(-)
 delete mode 100644 package/libnetfilter_conntrack/0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
