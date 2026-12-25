Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61158606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bRG0N39J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0rLgjbI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8105A60662;
	Fri, 25 Dec 2026 13:49:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1xrQ0srUZMyS; Fri, 25 Dec 2026 13:49:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D2CE16063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206592;
	b=U56wrp+MoyYKrpESXgGe/uQlSFUcER5964yjz/2WkW8+lIkgtgBAJm1P8D3dXGyWVtaZ
	 o7nAfnuCs3mRwKtDflropp2MkAl+8T/XdApdmGhTiZC9m+I1Y4wdbgaFXA9NH6vwv6q8K
	 6DXh1KggOUjLlCiriIUhGDV17PDcWtghQc86B4vqKXxNgJzhGo+PjW0h3y8QLCmSLTDiO
	 QOjxraYu0PeTyg3zBJ5nEVU8KDFBNlpBDhBagv3hnA4UxnNbjPujqcUezsEpHQl58dD8w
	 4xONlE5pPQjo0SXena3KO8Q2LVu1vQq+0ow2SnJlcaQr/nYLOvtfuJXduGGsDQiK8pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lmubjCSJmKjmsLnjAYtY4KIPJMF00nydM7G+uvbu0Ww=;
	b=Mf2JxqSxj89J5TtmNnehyLJkUeT9PMJC356TFrluBhDREKzXbN9AHtGJW8MJ4+COR6Hz
	 AlPIGfdwO7KjnbdFP7Yu+iPKYhhAn6vO7+vWX2+OCXu+OuCiUhD+K8+JqQaYgv1coFSoh
	 FiYtVxvdKTFqRXqlaAnEtvS6jzkiINp39Efr8ZgzwIS1ctIdnQPLZ2ZHenSCa3XHe1U+F
	 5tYrsfNvapJSXtmpy5Hkxk/7zizbMJs3lBVvGGEOxjxON/I2ALVkWvEqRrfT/VJ5JnV0o
	 /R9Aw5lUhIK88Hig6URStg3t6bCncxt8H8FWjjDkBrTswVSrYmjQTfE2zSvALq5kFQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798206592;
	bh=lmubjCSJmKjmsLnjAYtY4KIPJMF00nydM7G+uvbu0Ww=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bRG0N39J+4DPc9U7FGUB6v+UJEb+gnvMnfUqMpx3Syfn7yffP+P1sW7O7lmSKGAUj
	 0NJQjKzs/WzbhZQNibPIdOHwvUoL8OPA/ZeB8AMTHqsQ1PHU602BQblSEYrWCXQZAX
	 vnKneSE5TaBjc8ztmnFwUfjE+Gyf2nx6ZEp+8ElDlHxeJ0NqP1Qp1Cxh7ZHXdph2po
	 CqsWc9eKnjEFVSLx4dem0hrBtUC2CDsyaMXuWYH75RGHEuR69ZmIYx/oC33OtSL/ge
	 m3xA30pYpsn2ujVE/OGpK4l7BtDt5oUCnmoBrLdw4M7dqf26y9szxOTYSTnfmJ6jUu
	 TTJYcrYgkD+uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2CE16063E;
	Fri, 25 Dec 2026 13:49:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 937253A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:49:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7981B406D8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:49:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hGO3V4uHczim for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:49:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8FF77406CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=C0rLgjbI
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8FF77406CF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:49:50 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso2568356f8f.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 05:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798206588; x=1798811388; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9x43WTZgcwAu41Gus9SdWn5VAe74q0JwJzafVcJzY5o=;
 b=C0rLgjbI2LoZXcTcnKDKzvUd7tCyAfTZ+IPOd2hXMwr/ocSWQbI/gEREmVJzmKK0zi
 IZSgq8HV1s6C7/A1KLBRYGdN9k/D0mD83dazO7/s2LVj2q0/jiGYscjpgJkx5YWKnarl
 lfKdnENReKFsMeo2cfwpupJKVEDyKXzcp/WSWKfe35Sl9HU52CXRyIBZtLkjzJDdyLIm
 1Lj+aUG0YF0aJD7hPCYup/bNPRe5OQn57JWo2MQ1UI0xh9MaDSBaRRkz+YgylnGUvH89
 rh7NJxmNok0maA16zt2RLlWTTM5dBcEmgnVuqqskoX9CctdAFYxFU9Th+bzwKJmaobRq
 qUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798206588; x=1798811388;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9x43WTZgcwAu41Gus9SdWn5VAe74q0JwJzafVcJzY5o=;
 b=Heg61ef1gymVvXZz42XDARrlnmSKUwBsaZaXV0/sDkb/xjo2djpj4XaOM6FHs9EJ1J
 BIWroOMgD7nkQgTN9YgiljqPi1gvWBs1G8HkUfrJo8c/+nbeKwl/OainSpa5/V6ATQUL
 RDoo+9tFxTcGwhL8x2eK34sYVZjfbHM/Dy1u7+gaN7HfW9yjkwKcvWW2bx2Dr1P2lZOG
 GzY5c/1MSAJqYz6nGicmZZJyw8hFskTquYU76ZQsRFDPQjLde4vo2l2QOcYJ0XFgW0Wy
 r+LKZyhWJkSZJaHLQ5vvXGDNDnnvng76q/ISBFL//qwA340Jdb3Iey88clx7EFjyD2jp
 4lHw==
X-Gm-Message-State: AB4q+uGwWDyag7WJ00tyt4nt9rh+8GUusepG69ANTktcpsjWsTNE6wGI
 6V4Z1bkvOYesl7je1mL1qqbevyKfQtcYdMMlfwo5121TbsjMxwKG/HQoQdaekeV0dmU=
X-Gm-Gg: AZFdTZeKBz7CAgqUOaDN6ohWGYcXW3vAciUbo7B4NnFJ7csq4QjSak8CB2gwwfJZdZc
 B/wwgJw9R8HzHlyDhap8WsJl/aftrSyI8Sf/wW2zaVcUPn97rl97Rv9zGbWV6bO6ZMH/A8GD8xP
 mN1x0tYz9dsbJyRGRAP1fyloSNNOBWCHJ6XAHUyFqC65QThhjG/96B1+4VV3jbbqSQ8sxV0Du6S
 hh3wjEOmyyhplmQWLa2Csk652IDEqwOZw9gq7Xww/YMVLnl/+pAbwmjg/eYrWzWOfjBrZY0tR0j
 9NvnOKLC9f7TVRLitsfbxXPktq92c0k+LLOHwqbJnMSHw3Cto+L9qJQs0cNW/yo1unRtCOjDK+H
 9zhB/YJ4fkc0DcfDBrQINOAinOmHIdnDWGk05t7Ux70Fggn70xNfgbhK+TSBWWZpAeKjd2h0V6/
 lvCVzIke2lltwqZ2NpFt6CARn5weDK7hRJtc5E7vvwhCb+RoCHh9h7ET/H7JYQfpTG2RwXu+t8W
 j75dZ4IUdrAIegta6daQd0cI+xkhzna6pqyE8VdbvNFBa9bNPaVpCxdbBGphKZJ2niLgHtM4jZg
 cYw7+S3iwM6qcBHrlz5lJcpyipVyEaE4wn4G7ZHJ6PfgwbiTqSBu6NjkLb0vR7CodB7OmpMqXt1
 ITWWEekcact/bp9eg9xX3iHqNC3TUJzhSmVSf41hgYVyJQjAiUqekvoyuQmk9rrJS1FFrolsL7Q
 gqWppXlR1WmpquWk/YvQRxJfjgwU80SvYNTIBERK+GARKOPXXOm7eHx1ClzSKuTF+gwRMOeLyR6
 k0=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bdcf8bff3bmr192636495e9.33.1798206588064; 
 Fri, 25 Dec 2026 05:49:48 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz.
 [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm99870275e9.0.2026.12.25.05.49.47
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 05:49:47 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 14:49:47 +0100
Message-ID: <20261225134947.64959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/skeleton-init-systemd: fix deleting the
 copy of the target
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 261, systemd sets the mode of the root directory to 0555
in its tmpfiles.d. With glibc older than 2.39 and Linux 6.6 or newer, it
calls fchmodat2() directly and fakeroot does not catch that. The real
directory becomes read-only too, and the build fails when it deletes its
copy of the target directory:

  rm: cannot remove '/out/sd2/build/buildroot-fs/ext2/target/bin': Permission denied
  make: *** [fs/ext2/ext2.mk:66: /out/sd2/images/rootfs.ext2] Error 1

I saw it in the reference container, which has glibc 2.36, on Linux 7.0.
It does not happen when the container runtime blocks fchmodat2().

Set the same mode once more with chmod. fakeroot catches this one and
keeps the real directory writable. The image does not change.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
A build directory where this has already failed needs one "chmod u+w" on
the copy of the target directory, because the next build deletes that
copy first. The 2026.11 release has systemd 262 too.

 package/skeleton-init-systemd/fakeroot_tmpfiles.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/package/skeleton-init-systemd/fakeroot_tmpfiles.sh b/package/skeleton-init-systemd/fakeroot_tmpfiles.sh
index 8c28ccfa14..a032643fe9 100755
--- a/package/skeleton-init-systemd/fakeroot_tmpfiles.sh
+++ b/package/skeleton-init-systemd/fakeroot_tmpfiles.sh
@@ -57,3 +57,12 @@ ${HOST_SYSTEMD_TMPFILES} --no-pager --cat-config --root="$1" |
         --exclude-prefix=/dev --exclude-prefix=/proc --exclude-prefix=/run \
         --exclude-prefix=/sys --exclude-prefix=/tmp --exclude-prefix=/mnt \
         -
+ret=$?
+
+# systemd makes the root directory read-only (0555). With glibc older than 2.39
+# it does so with a system call that fakeroot doesn't catch, so the real
+# directory becomes read-only too and can't be deleted. Set the same mode again
+# with chmod, then fakeroot keeps the real directory writable.
+chmod "$(stat -c '%a' "$1")" "$1"
+
+exit $ret
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
